library(dplyr)
library(ggplot2)

data(mtcars)

summary_table <- mtcars %>%
  group_by(cyl) %>%
  summarise(
    average_mpg = mean(mpg),
    average_hp = mean(hp),
    count = n()
  )

print(summary_table)

ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point() +
  labs(
    title = "Relationship between Horsepower and MPG",
    x = "Horsepower",
    y = "Miles per Gallon"
  )