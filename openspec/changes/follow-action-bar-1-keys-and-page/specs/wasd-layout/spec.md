## ADDED Requirements

### Requirement: Page label
On "WASDBars", while action bar 1 isn't on page 1, orange text beside the cluster (right of it) SHALL name the page and the first key bound to page 1. It SHALL be hidden on page 1 and on other layouts, and SHALL update in and out of combat.

#### Scenario: Paged by accident
- **WHEN** the player presses Shift-4 on "WASDBars"
- **THEN** "Page 4 · Shift-1 for page 1" shows beside the cluster

#### Scenario: Back to page 1
- **WHEN** the player presses Shift-1
- **THEN** the text goes, and stances and forms change the cluster again

#### Scenario: No key for page 1
- **WHEN** nothing is bound to page 1 and action bar 1 is on page 4
- **THEN** the text reads "Page 4: stances won't change these buttons"

#### Scenario: Other layouts
- **WHEN** the character is on any other layout on page 4
- **THEN** no WASDBars text shows
