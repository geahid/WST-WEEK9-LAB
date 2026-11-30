# Task 1: Schema sketch, student org membership and events

**System:** a student organization that keeps its members, their programs, and the events they attend.

## Things, facts, relationships

- **Things:** programs, members, events.
- **Facts about each:** a program has a code and a name. A member has a student number, a name, an email, a year level, a join date. An event has a title, a venue, a date.
- **Relationships:**
  - One program has many members, and each member belongs to one program (**one-to-many**).
  - A member can attend many events, and an event is attended by many members (**many-to-many**). This needs the junction table `attendance`.

## Diagram

```
programs 1 ──────< members >────── attendance ──────< events
 (id PK)           (id PK)       (member_id, event_id PK)   (id PK)
                   program_id FK
```

`1 ──<` means one-to-many. `attendance` holds one row per member per event.

## Tables

### programs
| Column | Type | Notes |
|---|---|---|
| id | INT UNSIGNED AUTO_INCREMENT | **PK** |
| code | VARCHAR(10) NOT NULL | UNIQUE, for example BSIT |
| name | VARCHAR(100) NOT NULL | |

### members
| Column | Type | Notes |
|---|---|---|
| id | INT UNSIGNED AUTO_INCREMENT | **PK** |
| student_no | VARCHAR(15) NOT NULL | UNIQUE |
| first_name | VARCHAR(50) NOT NULL | |
| last_name | VARCHAR(50) NOT NULL | |
| email | VARCHAR(120) NOT NULL | UNIQUE |
| program_id | INT UNSIGNED NOT NULL | **FK** to programs(id) |
| year_level | TINYINT UNSIGNED NOT NULL | |
| joined_on | DATE NOT NULL | |

### events
| Column | Type | Notes |
|---|---|---|
| id | INT UNSIGNED AUTO_INCREMENT | **PK** |
| title | VARCHAR(120) NOT NULL | |
| venue | VARCHAR(100) NOT NULL | |
| event_date | DATE NOT NULL | |

### attendance (junction table)
| Column | Type | Notes |
|---|---|---|
| member_id | INT UNSIGNED NOT NULL | **FK** to members(id), part of the composite **PK** |
| event_id | INT UNSIGNED NOT NULL | **FK** to events(id), part of the composite **PK** |
| checked_in_at | DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP | |

The composite PK (member_id, event_id) means a member can't be checked in to the same event twice.

## Foreign keys and ON DELETE policies

| Foreign key | ON DELETE | Why |
|---|---|---|
| members.program_id to programs.id | **RESTRICT** | A program that still has members must not be deleted, or those members would have no program. |
| attendance.member_id to members.id | **CASCADE** | An attendance row means nothing without its member, so it should go when the member is removed. |
| attendance.event_id to events.id | **RESTRICT** | Deleting an event must not wipe the attendance history. The rows would have to be dealt with on purpose first. |

All three use ON UPDATE CASCADE so a changed id follows through to the child rows.

> **Make it yours:** the lab asks for a sketch on paper first. Redraw this by hand, and change anything you disagree with, such as a column, a type or a delete policy. Be ready to explain why you chose each one.
