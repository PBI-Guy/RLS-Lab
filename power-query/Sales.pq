let
    Source = #table(
        type table [SalesId = Int64.Type, RegionCode = text, Product = text,
            OrderDate = date, ShipDate = date, SalesAmount = Currency.Type, Units = Int64.Type],
        {
        {1, "N", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 100, 1},
        {2, "N", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 150, 2},
        {3, "N", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 200, 3},
        {4, "N", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 250, 4},
        {5, "N", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 300, 1},
        {6, "N", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 350, 2},
        {7, "N", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 400, 3},
        {8, "N", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 250, 4},
        {9, "S", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 200, 1},
        {10, "S", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 300, 2},
        {11, "S", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 400, 3},
        {12, "S", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 500, 4},
        {13, "S", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 600, 1},
        {14, "S", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 700, 2},
        {15, "S", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 800, 3},
        {16, "S", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 500, 4},
        {17, "W", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 300, 1},
        {18, "W", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 450, 2},
        {19, "W", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 600, 3},
        {20, "W", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 750, 4},
        {21, "W", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 900, 1},
        {22, "W", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 1050, 2},
        {23, "W", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 1200, 3},
        {24, "W", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 750, 4}
        }
    )
in
    Source
