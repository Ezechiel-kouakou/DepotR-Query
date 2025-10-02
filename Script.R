# création de graphique  de type bar pour comparer les notes entre <id> qui peut être ="manager;collegue;responsable etc...".
# j'ai ajouté une colorie en fin de script avec la commande =<id>, afin de donner une couleur 
# à chaque <id> avec le "note_general" la plus élévés  

ggplot(feedbacks_1_)+geom_point(mapping=aes(x=id,y=note_generale,colour=id))
nuages<-feedbacks_1_$constat_general

#Nuage de Mots à partir d'une base de données text issus de formulaire de recueille d'avis. 
library(tm)


corpus <- VCorpus(VectorSource(nuages))
inspect(corpus[1:6])
corpus <- tm_map(corpus,content_transformer(tolower)) 
corpus <- tm_map(corpus,removePunctuation)
regard <- inspect(corpus[1:6])
corpus <- tm_map(corpus,removeNumbers)
corpus <- tm_map(corpus, removeWords, stopwords("french"))

mat1 <- TermDocumentMatrix(corpus)
matrice <- as.matrix(mat1)
frequences <- sort(rowSums(matrice), decreasing = TRUE)
mots <- data.frame(word = names(frequences), freq = frequences)

set.seed(45)
wordcloud(words= mots$word,
          freq = mots$freq,
          min.freq = 200,
          max.words = 200,
          random.order = FALSE,
          colors = brewer.pal(8,"Paired"))


library(RColorBrewer)
display.brewer.all
warnings()

