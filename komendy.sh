#MAIN

#1.1

git commit #wpisujemy 2 razy aby utworzyć dwa nowe commit'y 

#1.2

git branch bugFix  #utworzenie bugFix
git checkout bugFix #przejście do bugFix

#1.3

git checkout -b bugFix # przejście i utworzenie bugFix
git commit #utworzenie commit w bugFix
git checkout main #przejście do main
git commit #utworzenie commit w main
git merge bugFix #połączenie bugFix i main

#1.4

git checkout -b bugFix #utworzenie i przejście do bugFix
git commit #utworzenie commit w bugFix
git checkout main #przejście do main
git commit #tworzenie commit
git checkout bugFix #przejście fo bugFix
git rebase main #integracja bugFix z main

#2.1

git checkout C4 #przeniesienie head do C4

#2.2

git checkout bugFix^ #odnalezienie rodzica bugFix

#2.3

git branch -f main C6 #przejście main do C6
git branch -f bugFix C0 #przejście bugFix do C0
git checkout HEAD~1 #przejście HEAD o jeden w górę

#2.4

git reset HEAD~1 #cofnięcie o local o 1
git checkout pushed #przejście do pushed
git revert HEAD #cofnięcie pushed

#3.1

git cherry-pick C3 C4 C7 #przeniesienie C3, C4, C7

#3.2

git rebase -i HEAD~4 #otworzenie graficznego interfejsu do zmiany kolejności

#4.1

git rebase -i main #przeniesienie pod main
git rebase bugFix main #przeniesienie main do bugFix

#4.2

git rebase -i HEAD~2 #przeniesienie dwóch commit
git rebase -i HEAD~1 #przeniesienie jednego commit 
git rebase -i HEAD~2 #przeniesienie dwóch commit
git rebase caption main #przeniesienie main do caption

#4.3

git checkout main #przejście do main
git cherry-pick C2 #przeniesienie C2
git commit --amend #utworzenie C2''
git cherry-pick C3 #przeniesienie C3

#4.4

git tag v0 C1 #tworzenie tagu v0 dla C1
git checkout C2 #przejście do C2
git tag v1 #tworzenie tagu v1 dla C2

#4.5

git describe side #sprawdzenie side
git describe main #sprawdzenie main
git commit #potrzebne do ukończenia poziomu


#5.1

git rebase bugFix main #przeniesienie bugFix pod main
git rebase bugFix side #przeniesienie side pod bugFix
git rebase side another #przeniesienie another pod side
git rebase another main przeniesienie main pod another

#5.2

git branch bugWork main^^2^ #utworzenie bugWork przy main i przjeście do góry po drugiej ściezce

#5.3

git checkout one #przejście do one
git cherry-pick C4 C3 C2 #przeniesienie C4, C3, C2
git checkout two #przejście do two
git cherry-pick C5 C4 C3 C2 #przeniesienei C5, C4, C3, C2
git branch -f three C2 #przejście three do C2

#REMOTE

#1.1
git clone #klonowanie repozytorium

#1.2

git commit #utworzenie C3
git checkout o/main #przejście do o/main
git commit #utworzenie C4

#1.3

git fetch #zaktualizowanie repozytorium

#1.4

git pull #zaktualizowanie repozytorium  i połączenie ostatnich elementów

#1.5

git clone #klonowanie repozytorium
git fakeTeamwork 2 #dodanie dwóch commitów
git commit #tworzenie commit
git pull #pobranie zmian

#1.6

git commit #tworzenie commit
git commit #tworzenie commit
git push #pobranie zmian

#1.7

git clone #kopiowanie repozytorium
git fakeTeamwork 1 #utworzenie w kopii jednego commit'a
git commit #utworzenie w oryginale commit'a
git pull --rebase #pobranie zmian z kopii i uporządkowanie ich
git push #przesłanie zmian do kopii

#1.8

git branch -f main o/main #utworzenie nowej gałęzi
git checkout -b feature C2 #przejście i przyłączenie C2
git push origin feature #przesłanie zmian

#2.1

git fetch #pobranie zmian bez łączenia
git rebase o/main side1 #przeniesienie gałęzi
git rebase side1 side2 #przeniesienie gałęzi
git rebase side2 side3 #przeniesienie gałęzi
git rebase side3 main #przeniesienie gałęzi
git push #przesłanie zmian

#2.2

git checkout main #przejście do main
git pull #pobranie zmian
git merge side1 #scalenie gałęzi
git merge side2 #scalenie gałęzi
git merge side3 #scalenie gałęzi
git push #przesłanie zmian

#2.3

git checkout -b side o/main #utworzenie gałęzi
git commit #utworzenie commit
git pull --rebase #pobranie zmian i uporządkowanie ich
git push #przesłanie zmian

#2.4

git push origin main #przesłanie do repozytorium zdalnego
git push origin foo #przesłanie do repozytorium zdalnego

#2.5

git push origin main^:foo #przesłanie jako foo
git push origin foo:main #przesłanie jako main

#2.6

git fetch origin C3:foo #pobranie jako foo
git fetch origin C6:main #pobranie jako main
git checkout foo #przejście do foo
git merge main #scalenie 

#2.7

git push origin :foo #usunięcie foo
git fetch origin :bar #usunięcie bar

#2.8

git pull origin C3:foo #pobranie C3 jako foo
git pull origin C2:side #pobranie C2 jako side