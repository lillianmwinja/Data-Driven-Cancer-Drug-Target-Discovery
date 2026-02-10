# Accessing the data

url<-"https://raw.githubusercontent.com/HackBio-Internship/public_datasets/main/R/datasets/data.tsv"

first_file<- read.delim(url)

head(first_file)

#Difference between untreated and treated(ΔE)
first_file$ΔE<-(first_file$Beta_Untreated_day14-first_file$Beta_5d.release_etoposide)

head(first_file)

#Determining more essential or less essential genes depending on the depmap score
more_essential_genes<-subset(first_file, Depmap< -1)
head(more_essential_genes)

less_essential_genes<-subset(first_file,Depmap>= -0.2 & Depmap<= 0.2)
head(less_essential_genes)

#Finding the genes whose change in expression is upregulated (ΔE > 0.2) and are more essential for cancer cells
upregulated_essential_genes<-subset(more_essential_genes, ΔE > 0.2)
View(upregulated_essential_genes)

#Conclusion
#The pathway that is more enriched is N-glycan biosynthesis.
#The impact of this pathway on cancer cell lines in the light of DNA damage;N-glycosylation,
#as the most common post-translational modification (PTM), is the crucial regulatory mechanism in 
#various cellular processes and emerges as a nuanced player in the intricate landscape of cancer chemoresistance ((Sun et al., 2024))


