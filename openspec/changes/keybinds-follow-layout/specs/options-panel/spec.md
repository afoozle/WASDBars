## MODIFIED Requirements

### Requirement: Setup and restore buttons
The page's Setup section SHALL have a Run setup button that does what `/wasd setup` does, and a Restore button that does what `/wasd restore` does, each with a one-line description.

#### Scenario: Run setup from the page
- **WHEN** the player clicks Run setup and then Set up in the window
- **THEN** the layout is set up, with its keys, exactly as with `/wasd setup`

#### Scenario: Restore from the page
- **WHEN** the player clicks Restore
- **THEN** the same restore popup appears as with `/wasd restore`
