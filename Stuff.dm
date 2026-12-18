mob/proc/cd()
	if(usr.drunkness>=100)
		usr<<"Your so drunk, you strip!"
		view()<<"[usr] strips!"
		usr.drunkness=0
		return

mob/verb/Touch()
	set src in oview(1)
	switch(input("Touch [src] where?")in list("Hand","Shoulder","Eye","Chest"))
		if("Hand")
			view()<<"[usr] holds [src]'s hand!"
		if("Shoulder")
			view()<<"[usr] pokes [src] on the shoulder!"
		if("Eye")
			view()<<"[usr] pokes [src] in the eye!"
		if("Chest")
			if(src.gender=="female")
				view()<<"[usr] pokes [src]'s boobs!"
				return
			else
				view()<<"[usr] pokes [src] in the chest!"
				return