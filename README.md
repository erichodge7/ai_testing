# MenuBar Calendar

A simple macOS menubar application that displays the current date and expands into a calendar view when clicked.

## Features

- Shows the current date in the menubar (e.g., "Feb 25")
- Click to expand and view the current month in a calendar grid
- Today's date is highlighted with an accent color
- Clean, native macOS interface
- Runs as a menubar-only app (no dock icon)

## Requirements

- macOS 13.0 or later
- Xcode 15.0 or later

## How to Build and Run

1. Open the project in Xcode:
   ```bash
   open MenuBarCalendar.xcodeproj
   ```

2. Select the "MenuBarCalendar" scheme from the scheme selector

3. Press `Cmd + R` to build and run the application

4. The app will appear in your menubar showing the current date

5. Click the date to see the calendar view

## Usage

- **Click** the date in the menubar to toggle the calendar view
- The calendar automatically updates the date display every minute
- Click outside the calendar popover to close it
- The current day is highlighted in blue

## Project Structure

- `AppDelegate.swift` - Main application delegate managing the menubar item
- `CalendarViewController.swift` - Calendar view controller displaying the month grid
- `Info.plist` - Configuration with LSUIElement set to hide the dock icon
