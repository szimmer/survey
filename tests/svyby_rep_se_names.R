## SE columns from svyby on replicate designs should be labelled
## like those from linearisation designs (se.Class1st, not se1)
library(survey)
d <- svydesign(~1, data=as.data.frame(Titanic), weights=~Freq)
r <- as.svrepdesign(d)

lin <- svyby(~Class, ~Survived, d, svymean, deff=TRUE)
rep <- svyby(~Class, ~Survived, r, svymean, deff=TRUE)
stopifnot(identical(names(lin), names(rep)))

m <- svymean(~Class, r)
stopifnot(identical(names(SE(m)), names(coef(m))))

## single statistic: column stays "se" for both design types
lin1 <- svyby(~Freq, ~Survived, d, svytotal)
rep1 <- svyby(~Freq, ~Survived, r, svytotal)
stopifnot(identical(names(lin1), names(rep1)))
