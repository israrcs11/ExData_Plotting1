data <- read.table("household_power_consumption.txt", header = TRUE,
                   sep = ";", na.strings = "?", stringsAsFactors = FALSE)

subset_data <- data[data$Date %in% c("1/2/2007", "2/2/2007"), ]
subset_data$DateTime <- strptime(paste(subset_data$Date, subset_data$Time), 
                                 format = "%d/%m/%Y %H:%M:%S")

png("plot1.png", width = 480, height = 480)
hist(subset_data$Global_active_power, col = "red", 
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()
