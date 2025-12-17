Attached are files to help create a datbase for a theoretical marketplace for buying and selling Pokemon cards.

The database consists of tables for users, cards, and current listings. Users would be able to create listings
for specific cards that they own, view other listings, and complete transactions between other users for cards.

In order to create the datbase you should,
    1. Connect to a SQL server in an IDE of your choice
    2. Open the database creation script .sql file
    3. Run the entire database creation script

Now to populate the database with sample data,
    1. Make sure you're using the PokemonTCG_Marketplace databse
    2. Open the insert script .sql file
    3. Run the entire insert script

You should now hopefully have a fully populated database that you can start querying.

Some key queries for a database like this could look like,
    - Searching for listings of a specific card that a user might be looking for
    - Searching for listings made by a user to see the kinds of cards they're either looking for or trying to get rid of
    - Searching for transactions made in certain timeframes to see what cards are popular during a given period
    - Searching all availible listings in a given price range in order to fit a budget when purchasing cards