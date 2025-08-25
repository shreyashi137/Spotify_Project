#Creating Database
Create Database Spotify
;

Use Spotify
;


Select *
From Spotify_Songs
;

# Top 10 Most Popular Songs
Select Song_Title, Artist, Popularity
From Spotify_Songs
Order by Popularity DESC
Limit 10
;


#Number Of Songs Per Genre
Select Genre, count(*) As Total_Songs
From Spotify_Songs
Group By Genre
Order By Total_Songs DESC
;


#Average Popularity By Gere
Select Year, Avg(Popularity) As Avg_Popularity
From Spotify_Songs
Group By Year
Order By Year
;


# Songs Explicit Contest
Select Song_Title, Artist, Explicit_Content
From Spotify_Songs
Where Explicit_Content = "Yes"
;

Select *
From Spotify_Songs
;

