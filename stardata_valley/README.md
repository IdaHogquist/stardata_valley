# <img src="./brown_chicken.png" width="32" alt="SDV Brown Chicken"/> Stardata Valley

This is a little project I made to practise my SQL skills, based on my newest obsession: **Stardew Valley**.  
For those of you who don’t know, Stardew Valley is a cozy and relaxing farming game (unless you’re like me and want to make tons of money and *“win”* the game in the shortest time possible).

In the game’s virtual town, there are villagers you can befriend. The fastest way to build friendship is by giving them gifts:

- ❤️ **Loved gift** → +80 friendship  
- 💛 **Liked gift** → +45 friendship  
- 💔 **Hated gift** → –40 friendship  

You can read all of this on the [Stardew Valley Wiki](https://stardewvalleywiki.com/List_of_All_Gifts), but I wasn’t a big fan of how the preferences were displayed there.
So I built my own structured dataset — focusing only on the six bachelors (priorities, ok?).

---

## 📂 Project Files

This repo includes:

- `villagers.csv` – Villager IDs, names, and birthdays  
- `items.csv` – Item IDs, item names, categories, and gift tags (e.g. Universal Like)  
- `gift_preferences.csv` – Mapping between villager and item, with the gift preference (Love / Like / Neutral / Dislike / Hate)
- `queries.sql` – A collection of example queries with comments and insights

---

## 🛠️ What I Practiced

This project gave me hands-on practice with relational database design and query writing.  
You can see some example queries in [`queries.sql`](./queries.sql), including:

- Multi-table joins across `villagers`, `items`, and `gift_preferences`  
- Filtering with `WHERE`, `IN`, and `LIKE`  
- Aggregations using `COUNT` and `GROUP BY`  
- Conditional logic with `CASE WHEN`  
- Subqueries and calculated fields (e.g. percentages)  
- Basic data cleaning (e.g. using `TRIM()` to fix string formatting issues)


---

## ✨ What This Project Shows

- That I can structure raw reference data into usable, normalized tables  
- That I can write functional and readable SQL queries for different use cases  
- That I can stick with a tedious, repetitive task and finish it  
  *(I will not admit how long it took me to manually enter the entire `gift_preferences` file)*

---

## 🎯 Why I Made This

I built this dataset from scratch to practice SQL in a way that felt fun and personal.  
Since the Stardew Valley gift preference page on the wiki always confused me, it made sense to organize the data myself and use it as a learning tool.

---

## 📈 Next Steps

Further analysis to later build visual story telling dashboards using Power BI.

