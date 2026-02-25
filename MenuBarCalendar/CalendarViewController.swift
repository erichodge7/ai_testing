import Cocoa

class CalendarViewController: NSViewController {
    private var calendar = Calendar.current
    private var currentDate = Date()
    private var monthLabel: NSTextField!
    private var calendarGrid: NSGridView!
    private var headerView: NSView!
    private var gridContainer: NSView!

    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 280, height: 320))
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.wantsLayer = true
        view.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor

        headerView = NSView()
        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)

        let prevButton = NSButton(title: "‹", target: self, action: #selector(previousMonth))
        prevButton.bezelStyle = .inline
        prevButton.isBordered = false
        prevButton.font = NSFont.systemFont(ofSize: 20, weight: .light)
        prevButton.translatesAutoresizingMaskIntoConstraints = false

        monthLabel = NSTextField(labelWithString: "")
        monthLabel.font = NSFont.boldSystemFont(ofSize: 16)
        monthLabel.alignment = .center
        monthLabel.translatesAutoresizingMaskIntoConstraints = false

        let nextButton = NSButton(title: "›", target: self, action: #selector(nextMonth))
        nextButton.bezelStyle = .inline
        nextButton.isBordered = false
        nextButton.font = NSFont.systemFont(ofSize: 20, weight: .light)
        nextButton.translatesAutoresizingMaskIntoConstraints = false

        headerView.addSubview(prevButton)
        headerView.addSubview(monthLabel)
        headerView.addSubview(nextButton)

        gridContainer = NSView()
        gridContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(gridContainer)

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            prevButton.leadingAnchor.constraint(equalTo: headerView.leadingAnchor),
            prevButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),

            monthLabel.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            monthLabel.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            monthLabel.topAnchor.constraint(equalTo: headerView.topAnchor),
            monthLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor),

            nextButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor),
            nextButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),

            gridContainer.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 16),
            gridContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            gridContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            gridContainer.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor, constant: -16),
        ])

        updateMonthLabel()
        buildCalendarGrid()
    }

    private func buildCalendarGrid() {
        calendarGrid?.removeFromSuperview()

        let weekdayLabels = createWeekdayLabels()
        let calendarDays = createCalendarDays()

        calendarGrid = NSGridView(views: [weekdayLabels] + calendarDays)
        calendarGrid.translatesAutoresizingMaskIntoConstraints = false
        calendarGrid.rowSpacing = 8
        calendarGrid.columnSpacing = 8
        for i in 0..<7 {
            calendarGrid.column(at: i).width = 28
        }
        gridContainer.addSubview(calendarGrid)

        NSLayoutConstraint.activate([
            calendarGrid.topAnchor.constraint(equalTo: gridContainer.topAnchor),
            calendarGrid.leadingAnchor.constraint(equalTo: gridContainer.leadingAnchor),
            calendarGrid.trailingAnchor.constraint(equalTo: gridContainer.trailingAnchor),
            calendarGrid.bottomAnchor.constraint(equalTo: gridContainer.bottomAnchor),
        ])
    }

    @objc private func previousMonth() {
        currentDate = calendar.date(byAdding: .month, value: -1, to: currentDate)!
        updateMonthLabel()
        buildCalendarGrid()
    }

    @objc private func nextMonth() {
        currentDate = calendar.date(byAdding: .month, value: 1, to: currentDate)!
        updateMonthLabel()
        buildCalendarGrid()
    }

    private func createWeekdayLabels() -> [NSView] {
        let weekdaySymbols = calendar.veryShortWeekdaySymbols
        return weekdaySymbols.map { symbol in
            let label = NSTextField(labelWithString: symbol)
            label.font = NSFont.systemFont(ofSize: 11, weight: .semibold)
            label.alignment = .center
            label.textColor = .secondaryLabelColor
            return label
        }
    }

    private func createCalendarDays() -> [[NSView]] {
        var rows: [[NSView]] = []
        let today = calendar.startOfDay(for: Date())

        guard let monthInterval = calendar.dateInterval(of: .month, for: currentDate),
              let monthFirstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start) else {
            return rows
        }

        var currentWeekDate = monthFirstWeek.start

        while currentWeekDate < monthInterval.end {
            var week: [NSView] = []

            for _ in 0..<7 {
                let dayLabel = NSTextField(labelWithString: "")
                dayLabel.font = NSFont.systemFont(ofSize: 13)
                dayLabel.alignment = .center
                dayLabel.isBordered = false
                dayLabel.isEditable = false
                dayLabel.backgroundColor = .clear

                if calendar.isDate(currentWeekDate, equalTo: monthInterval.start, toGranularity: .month) {
                    let day = calendar.component(.day, from: currentWeekDate)
                    dayLabel.stringValue = "\(day)"
                    dayLabel.textColor = .labelColor

                    if calendar.isDate(currentWeekDate, inSameDayAs: today) {
                        dayLabel.textColor = .white
                        dayLabel.wantsLayer = true
                        dayLabel.layer?.backgroundColor = NSColor.controlAccentColor.cgColor
                        dayLabel.layer?.cornerRadius = 12
                    }
                } else {
                    dayLabel.stringValue = ""
                }

                week.append(dayLabel)
                currentWeekDate = calendar.date(byAdding: .day, value: 1, to: currentWeekDate)!
            }

            rows.append(week)

            if currentWeekDate >= monthInterval.end {
                break
            }
        }

        return rows
    }

    private func updateMonthLabel() {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        monthLabel.stringValue = formatter.string(from: currentDate)
    }
}
