library(data.table)

set.seed(123)

n <- 500000

sales <- data.table(

TransactionID=1:n,

CustomerID=sample(10001:99999,n,TRUE),

CustomerName=paste0("Customer_",sample(1:100000,n,TRUE)),

Gender=sample(c("Male","Female"),n,TRUE),

Age=sample(18:65,n,TRUE),

ProductID=sample(1001:1100,n,TRUE),

ProductName=paste0("Product_",sample(1:100,n,TRUE)),

Category=sample(c("Electronics","Furniture",
"Clothing","Food"),n,TRUE),

Quantity=sample(1:10,n,TRUE),

UnitPrice=round(runif(n,100,5000),2),

Discount=sample(c(5,10,15,20),n,TRUE),

GST=18,

PaymentMethod=sample(c("Cash","Card","UPI","Net Banking"),n,TRUE),

City=sample(c("Chennai","Madurai","Coimbatore",
"Trichy","Salem"),n,TRUE),

State="Tamil Nadu",

OrderDate=sample(seq(as.Date("2024-01-01"),
as.Date("2024-12-31"),by="day"),n,TRUE),

SalesPerson=paste0("SP_",sample(1:100,n,TRUE))

)

fwrite(sales,"sales_transactions.csv")


sales <- fread("sales_transactions.csv")

head(sales,10)

tail(sales,10)

dim(sales)

str(sales)

names(sales)

summary(sales)

colSums(is.na(sales))

sum(duplicated(sales))

uniqueN(sales$CustomerID)

uniqueN(sales$ProductID)

uniqueN(sales$City)

sales <- unique(sales)

setnames(sales,"UnitPrice","Price")

setcolorder(sales,c(
"TransactionID","CustomerID","CustomerName",
"ProductID","ProductName","Category",
"Quantity","Price","Discount",
"GST","PaymentMethod","City",
"State","OrderDate","SalesPerson",
"Gender","Age"))

sales[,OrderDate:=as.Date(OrderDate)]

sales[,CustomerName]

sales[,.(CustomerName,Category,Price)]

sales[Price>3000]

sales[Price>3000 & Quantity>=5]

sales[order(Price)]

sales[order(-Price)]

sales[order(-Price)][1:20]

sales[order(-Quantity)][1:20]

sales[,Revenue:=Quantity*Price]

sales[,DiscountAmount:=Revenue*Discount/100]

sales[,GSTAmount:=Revenue*GST/100]

sales[,NetRevenue:=Revenue-DiscountAmount+GSTAmount]

setkey(sales,CustomerID)

sales[J(15000)]

setkey(sales,ProductID)

sales[J(1050)]

customer_summary<-

sales[,.(

TotalOrders=.N,

TotalRevenue=sum(NetRevenue),

AverageRevenue=mean(NetRevenue)

),

by=CustomerID]

product_summary<-

sales[,.(

TotalQuantity=sum(Quantity),

TotalRevenue=sum(NetRevenue)

),

by=ProductName]

city_summary<-

sales[,.(

Transactions=.N,

TotalRevenue=sum(NetRevenue)

),

by=City]

category_summary<-

sales[,.(

TotalRevenue=sum(NetRevenue),

AverageRevenue=mean(NetRevenue)

),

by=Category]

city_summary[order(-TotalRevenue)][1]

product_summary[order(-TotalRevenue)][1]

customer_summary[order(-TotalOrders)][1]

sales[, .N, by=PaymentMethod][order(-N)]

sales[,mean(NetRevenue)]

category_summary[order(-TotalRevenue)][1]

customer_summary[order(-TotalRevenue)][1:20]

product_summary[order(-TotalQuantity)][1:20]

dir.create("Output",showWarnings=FALSE)

fwrite(customer_summary,
"Output/customer_summary.csv")

fwrite(product_summary,
"Output/product_summary.csv")

fwrite(city_summary,
"Output/city_summary.csv")

fwrite(category_summary,
"Output/category_summary.csv")

png("Output/city_transactions.png")
barplot(city_summary$Transactions,
names.arg=city_summary$City,
main="Transactions by City")
dev.off()

png("Output/category_revenue.png")
barplot(category_summary$TotalRevenue,
names.arg=category_summary$Category,
main="Revenue by Category")
dev.off()

top20<-customer_summary[order(-TotalRevenue)][1:20]

png("Output/top_customers.png")
barplot(top20$TotalRevenue,
names.arg=top20$CustomerID,
las=2,
main="Top 20 Customers")
dev.off()

pay<-sales[,.N,by=PaymentMethod]

png("Output/payment_distribution.png")
pie(pay$N,
labels=pay$PaymentMethod,
main="Payment Distribution")
dev.off()