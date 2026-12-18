turf
	icon='wood.dmi'
	name=""
	Wall
		icon_state="Wall"
		density=1
	Wall2
		icon_state="Wall2"
		density=1
	Water
		icon_state="Water"
		density=1
	Mall
		icon_state="Mall"
	Discoland
		icon_state="r"
		New()
			a()
		proc
			a()
				sleep(10)
				switch(rand(1,5))
					if(5)
						icon_state="r"
					if(4)
						icon_state="g"
					if(3)
						icon_state="b"
					if(2)
						icon_state="p"
					if(1)
						icon_state="y"
				a()
obj
	icon='wood.dmi'
	name=""
	TV
		icon_state="TV"
		density=1
	Table
		icon_state="Table"
		density=1
	Chair
		icon_state="Chair"
	Chairu
		icon_state="Chairu"
	Counter
		icon_state="Counter"
		density=1
	Counter1
		icon_state="Counter1"
		density=1
	Counter2
		icon_state="Counter2"
		density=1
	Counter3
		icon_state="Counter3"
		density=1
	Counter4
		icon_state="Counter4"
		density=1
	sign1
		icon='sign.dmi'
		Click()
			usr<<"Disco Land"
	sign2
		icon='sign.dmi'
		Click()
			usr<<"Pub"

mob/fred
	icon='fred.dmi'
	verb
		Talk()
			set src in view(2)
			usr<<"Hello! Welcome to Disco Land!"

mob/bob
	icon='bob.dmi'
	verb
		Talk()
			set src in view(2)
			usr<<"Hello! Welcome to Disco Land!"





mob/bartender
	icon='bartender.dmi'
	verb
		Talk()
			set src in view(2)
			usr<<"Yo! Here take some beer!"
			usr.contents += new /obj/beer
mob/var/drunkness=0

obj
	beer
		name="beer"
		icon='d.dmi'
		Click()
			set src in usr
			usr<<"You drink the beer and get drunk!"
			usr.icon_state="2"
			usr.drunkness+=5
			usr.cd()
			sleep(200)
			usr.drunkness-=5
			usr.icon_state=""
			del src
mob/Stat()
	stat("Important Stats")
	stat("Name",name)
	stat("Gender",gender)
	stat("Drunkness",drunkness)
	statpanel("Inventory",usr.contents)

mob/Logout()
	del usr

mob/Login()
	usr.loc=locate(6,2,1)
	switch(input("What is your gender?")in list("M","F","N"))
		if("M")
			usr.icon='baseicon.dmi'
			usr.gender="male"
		if("F")
			usr.icon='baseicon4.dmi'
			usr.gender="female"
		if("N")
			usr.icon='baseicon8.dmi'
			usr.gender="neuter"
area
	leavepub
		Enter()
			usr.loc=locate(7,9,2)
	enterpub
		Enter()
			usr.loc=locate(6,2,1)
	enterdisco
		Enter()
			usr.loc=locate(usr.x,2,4)
	leavedisco
		Enter()
			usr.loc=locate(usr.x,9,3)
	enterarea2
		Enter()
			usr.loc=locate(2,usr.y,3)
	exitarea2
		Enter()
			usr.loc=locate(9,usr.y,2)