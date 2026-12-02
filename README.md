A GTM team can have plenty of data and still not know where the funnel stands.

In a previous role, I saw this up close. Pipeline, campaign and CRM numbers lived in a lot of separate Google Sheets. There was one dashboard built on top of them, and it could only answer a few questions. Anything else meant opening another sheet, pulling an export and reconciling numbers by hand.

The cost isn't just time. Two people could quote two different win rates. Nobody could see in one place where deals were getting stuck, which channels were worth the spend, or what the reps were doing.

The fix isn't a better spreadsheet. It's one source of truth with a dashboard on top that answers the questions a GTM team actually asks.

So I built what I wish that team had:

- One MySQL database that holds the whole funnel: campaigns, leads, opportunities, stage history, rep activity and marketing spend
- A Power BI dashboard where each page answers one question: How are we doing overall? Where do we lose people between lead and won deal? Which channels earn their spend? How are reps and deals performing? What's happening right now?

One model means one definition of win rate, one definition of CAC, and the same number on every page.

A note on the data: it's simulated, because I can't use company data. The problem is real, and the design is what I'd bring to a real team.

Code, SQL and dashboard: [GitHub link]

If you work in RevOps or sales ops: what does your team's reporting look like today? One dashboard, or a pile of sheets?

#RevOps #GTM #SalesOps #PowerBI #DataAnalytics #MySQL
