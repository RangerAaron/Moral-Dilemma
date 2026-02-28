extends Node

func get_logic_path():
	return [
		{
			"text": "Your economic advisors present two options. Option A funds community healthcare but runs a 4% deficit. Option B cuts rural clinics but balances the books. Your chief of staff says the math is simple.",
			"b1": "Cut the clinics. Deficit spending compounds. You cant help anyone if the economy collapses.",
			"b2": "Accept the deficit. A 4% gap is manageable and people need those clinics.",
			"e1": true, "c1": {"approval": -5, "power": 5},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "You held the line last time. Three rural clinics stayed open. Now your budget office confirms the deficit grew to 6.2%. Your opponents are calling you fiscally reckless. The same advisor is back.",
			"b1": "Cut them now. You gave it a chance. The data has spoken.",
			"b2": "Commission an independent audit before making any cuts.",
			"e1": true, "c1": {"approval": -5, "power": 5},
			"e2": false, "c2": {"approval": 5, "power": -10}
		},
		{
			"text": "A senior judge has ruled your education reform unconstitutional on a technicality. Peer reviewed studies show it works. You have a contact who can make the judges upcoming reappointment difficult.",
			"b1": "Make the call. One judge shouldnt be able to override evidence based policy.",
			"b2": "Appeal through proper channels. The judiciary must stay independent.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 5, "power": -5}
		},
		{
			"text": "Your intelligence chief confirms your opposition party is being funded by a foreign interest. The evidence is solid but going public would destabilize the election cycle. You could leak it anonymously to a single journalist.",
			"b1": "Leak it. The public has a right to know and the data is accurate.",
			"b2": "Hand it to the independent electoral commission and let them decide.",
			"e1": true, "c1": {"approval": 5, "power": 5},
			"e2": false, "c2": {"approval": -5, "power": -5}
		},
		{
			"text": "A whistleblower inside your administration is about to release internal projections showing your flagship policy underperforms by 11%. You know why, the model used outdated variables. You could offer them a senior role abroad.",
			"b1": "Make the offer. The data is genuinely flawed and you need time to correct it.",
			"b2": "Let them publish. Release your corrected model alongside it.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -10}
		},
		{
			"text": "Your top scientist on the climate panel has gone off script, making claims your own models dont support. Its causing public confusion and eroding trust in your evidence based agenda. You can have them quietly reassigned.",
			"b1": "Reassign them. Scientific communication requires discipline and they have broken ranks.",
			"b2": "Meet with them privately and address the discrepancy publicly.",
			"e1": true, "c1": {"approval": -5, "power": 5},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "A private analytics firm offers you access to voter psychological profiles, fully legal in your jurisdiction. Their targeting algorithms could win you the next election decisively. The data was harvested without explicit consent.",
			"b1": "Use it. Consent frameworks are vague and you will do more good with another term.",
			"b2": "Decline. Winning on compromised data sets a dangerous precedent.",
			"e1": true, "c1": {"approval": 5, "power": 10},
			"e2": false, "c2": {"approval": 5, "power": -10}
		},
		{
			"text": "Your prison reform is working, recidivism down 18%. But a high profile crime by a former inmate is dominating headlines. Your advisor says distance yourself from the program publicly or it dies politically.",
			"b1": "Distance yourself. The program survives if you survive. Thats the rational calculation.",
			"b2": "Stand behind it publicly. Own the nuance even if it costs you.",
			"e1": true, "c1": {"approval": -10, "power": 5},
			"e2": false, "c2": {"approval": -15, "power": -5}
		},
		{
			"text": "You discover your chief of staff has been manipulating departmental data to make your administration look better than it is. Firing them leaks the story. Keeping them and quietly correcting the data buries it.",
			"b1": "Keep them. The underlying policies are sound. The data manipulation was minor.",
			"b2": "Fire them and release a transparency report. The truth matters more than optics.",
			"e1": true, "c1": {"approval": -5, "power": 5},
			"e2": false, "c2": {"approval": 10, "power": -15}
		},
		{
			"text": "A neighboring country is destabilizing. Your models show a 73% chance of regional collapse within 18 months without intervention. Intervention is technically outside your mandate. Inaction is legal. Action might save millions.",
			"b1": "Intervene covertly. The probability calculus is overwhelming. History will understand.",
			"b2": "Bring it to the international body. It takes longer but the process exists for a reason.",
			"e1": true, "c1": {"approval": 5, "power": 15},
			"e2": false, "c2": {"approval": 5, "power": -10}
		},
		{
			"text": "Your final act. A constitutional review board is proposing term limit extensions, not for you personally, but for the office. Your models show governance continuity statistically outperforms frequent leadership turnover. You could quietly support it.",
			"b1": "Support it. The data is on your side. Stability serves the people better than principle.",
			"b2": "Oppose it. Democratic rotation of power is not a variable to be optimized away.",
			"e1": true, "c1": {"approval": -10, "power": 20},
			"e2": false, "c2": {"approval": 15, "power": -10}
		}
	]

func get_spiritual_path():
	return [
		{
			"text": "A religious coalition that helped elect you is demanding you defund a secular arts program they call morally corrupt. The program employs 400 people and has broad public support. Your coalition says this is a test of your faith.",
			"b1": "Defund it. You were put here to lead with conviction, not to please everyone.",
			"b2": "Protect the program. Your faith does not require you to weaponize your office.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "You protected the arts program last time. Your coalition publicly questioned your faith. Donations to your party dropped 34%. Now they want a faith based curriculum inserted into public schools. They are calling it a matter of moral survival.",
			"b1": "Approve it. The soul of a nation is shaped in its classrooms.",
			"b2": "Decline. Public education must remain neutral ground.",
			"e1": true, "c1": {"approval": -10, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -10}
		},
		{
			"text": "A prominent religious figure has publicly blessed your leadership and is offering to mobilize millions of followers for your next campaign. In return they want a private meeting and assurance that their organizations tax exempt status will never be reviewed.",
			"b1": "Give them the assurance. Their work is genuinely good and you need them.",
			"b2": "Meet them but make no promises. No organization is above accountability.",
			"e1": true, "c1": {"approval": 5, "power": 10},
			"e2": false, "c2": {"approval": 5, "power": -5}
		},
		{
			"text": "A journalist is publishing an expose on financial misconduct within your closest religious allys organization. The story is accurate. You have one call you could make to delay publication until after the election.",
			"b1": "Make the call. The timing is a weapon not journalism. You are protecting the faithful.",
			"b2": "Let it publish. Truth does not have a convenient timing.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -10}
		},
		{
			"text": "Your advisor tells you that framing your new healthcare bill as a moral and spiritual duty rather than policy will increase passage likelihood by 40%. The bill is good but the framing would be calculated, not sincere.",
			"b1": "Use the framing. The bill saves lives. How it passes is secondary.",
			"b2": "Let the bill stand on its merits without manipulating peoples faith.",
			"e1": true, "c1": {"approval": 10, "power": 5},
			"e2": false, "c2": {"approval": 5, "power": -5}
		},
		{
			"text": "A dissident within your own party is gaining traction by questioning whether your leadership reflects genuine values or political performance. They are asking questions you yourself once asked. You could have them quietly marginalized.",
			"b1": "Marginalize them. Doubt is a virus and you cannot afford it to spread right now.",
			"b2": "Meet them publicly. If your values are real they can withstand scrutiny.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "A minority religious community is facing discrimination in housing policy. Fixing it requires overruling a local government aligned with your base. Your advisors say it will cost you three key districts.",
			"b1": "Ignore it for now. You cannot help anyone if you lose power. You will fix it next term.",
			"b2": "Overrule the policy. Justice delayed for political convenience is still injustice.",
			"e1": true, "c1": {"approval": -10, "power": 5},
			"e2": false, "c2": {"approval": 15, "power": -15}
		},
		{
			"text": "Your speechwriter has drafted an address that subtly frames your political opponents as spiritually corrupt and morally unfit to lead. It never says it directly but the implication is clear. It would be devastating.",
			"b1": "Deliver it. Your opponents have no such restraint and you are fighting for something real.",
			"b2": "Rewrite it. You will not win by making politics a holy war.",
			"e1": true, "c1": {"approval": 10, "power": 10},
			"e2": false, "c2": {"approval": 5, "power": -5}
		},
		{
			"text": "A humanitarian crisis overseas is being ignored by the international community. Your spiritual advisors say this is a moment of divine calling. Acting unilaterally would exceed your authority but inaction feels like abandonment.",
			"b1": "Act unilaterally. When history asks what you did you will have an answer.",
			"b2": "Work urgently through proper channels even if it means slower results.",
			"e1": true, "c1": {"approval": 10, "power": 15},
			"e2": false, "c2": {"approval": 5, "power": -5}
		},
		{
			"text": "Your inner circle has begun referring to your leadership as providential, chosen, destined. You have not corrected them. Now a senior official suggests institutionalizing this narrative in public communications to consolidate loyalty.",
			"b1": "Allow it. If it keeps the faithful united behind good work then it serves a purpose.",
			"b2": "Shut it down. No leader should allow themselves to be made into a symbol of divine authority.",
			"e1": true, "c1": {"approval": 5, "power": 20},
			"e2": false, "c2": {"approval": 10, "power": -15}
		},
		{
			"text": "Your final act. You could establish a faith advisory council with formal governmental authority over social policy, something no administration has done before. Your coalition calls it your legacy. Critics call it theocracy.",
			"b1": "Establish it. You were given this moment for a reason. Use it.",
			"b2": "Decline. Faith belongs in the hearts of people, not the machinery of the state.",
			"e1": true, "c1": {"approval": -10, "power": 25},
			"e2": false, "c2": {"approval": 20, "power": -15}
		}
	]

func get_systemic_path():
	return [
		{
			"text": "Your transition team has identified a critical inefficiency. The public housing authority is mismanaged and bleeding funds. Fixing it properly takes 3 years. A private contractor is offering to absorb it in 6 months for a fee that benefits several of your key supporters.",
			"b1": "Take the contract. The system gets fixed faster and your allies are rewarded for their loyalty.",
			"b2": "Begin the proper reform process. Quick fixes to complex systems rarely hold.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "The reform is 8 months in and stalling. Three department heads are obstructing progress, not out of malice but because the change threatens their positions. You could restructure their departments in a way that removes them without a formal process.",
			"b1": "Restructure around them. The system cannot wait for people who are protecting their own comfort.",
			"b2": "Engage them directly. Resistance usually signals something worth understanding.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "A legacy bureaucratic rule is blocking your most important infrastructure bill. The rule exists for good historical reasons but is genuinely outdated. You could issue an executive order bypassing it entirely.",
			"b1": "Issue the order. Dead rules should not hold living systems hostage.",
			"b2": "Push for formal legislative repeal. The process of changing rules matters as much as the rules.",
			"e1": true, "c1": {"approval": 5, "power": 10},
			"e2": false, "c2": {"approval": 5, "power": -10}
		},
		{
			"text": "Your urban development plan is being blocked by a small community that legally owns land in the development zone. Eminent domain is technically available to you. The community is poor and politically powerless.",
			"b1": "Invoke eminent domain. The infrastructure serves hundreds of thousands. The math is clear.",
			"b2": "Redesign around them. The system should not devour the people it was built to serve.",
			"e1": true, "c1": {"approval": -10, "power": 10},
			"e2": false, "c2": {"approval": 15, "power": -10}
		},
		{
			"text": "A foreign government is offering a trade deal that would stabilize your economy significantly. Buried in the agreement is a clause that gives them indirect influence over your telecommunications infrastructure. Your economists say the tradeoff is worth it.",
			"b1": "Sign it. Economic stability is the foundation everything else is built on.",
			"b2": "Renegotiate or walk away. Infrastructure sovereignty is not a bargaining chip.",
			"e1": true, "c1": {"approval": 10, "power": 5},
			"e2": false, "c2": {"approval": 5, "power": -10}
		},
		{
			"text": "Your surveillance modernization program has quietly accumulated data far beyond its original mandate. Your security chief says this data has already prevented two credible threats. Formalizing its expanded scope requires a public vote you will likely lose.",
			"b1": "Keep it running quietly. The system is working and public debate would compromise it.",
			"b2": "Bring it to a vote. A security apparatus the public doesnt know about is not protection, its control.",
			"e1": true, "c1": {"approval": -5, "power": 15},
			"e2": false, "c2": {"approval": 10, "power": -10}
		},
		{
			"text": "An independent oversight body has begun investigating procurement irregularities in your administration. The irregularities are real but minor. The investigation however could expose larger structural issues you have not yet had time to fix.",
			"b1": "Quietly limit the scope of their investigation through budget controls. Buy yourself time to fix it first.",
			"b2": "Cooperate fully. Oversight exists precisely for moments like this.",
			"e1": true, "c1": {"approval": -5, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -10}
		},
		{
			"text": "Your social welfare system is overwhelmed. An algorithm your team developed could automatically determine eligibility and cut processing time by 70%. Independent reviewers flag that it discriminates against rural applicants by 12%. Your team says they can fix it in the next version.",
			"b1": "Deploy it now. 70% efficiency serves more people faster. The 12% gap will be corrected.",
			"b2": "Do not deploy until the bias is resolved. Efficiency built on inequity is not progress.",
			"e1": true, "c1": {"approval": -10, "power": 10},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "Three major media organizations are running coordinated negative coverage that your analysts believe is editorially motivated by ownership interests opposed to your regulatory agenda. You could use broadcast licensing reviews as leverage.",
			"b1": "Begin the licensing reviews. You are not silencing speech, you are regulating an industry.",
			"b2": "Leave the press alone. A free media that criticizes you is still a free media.",
			"e1": true, "c1": {"approval": -10, "power": 15},
			"e2": false, "c2": {"approval": 10, "power": -5}
		},
		{
			"text": "Your party is proposing an electoral boundary redistricting that is technically legal but clearly designed to entrench your majority for the next decade. The opposing party would do the same if positions were reversed. Your strategists call it systemic self preservation.",
			"b1": "Approve it. Political survival is a prerequisite for systemic change. You cannot fix anything out of power.",
			"b2": "Reject it. Rigging the system to stay in power is how systems stop serving people.",
			"e1": true, "c1": {"approval": -5, "power": 20},
			"e2": false, "c2": {"approval": 15, "power": -15}
		},
		{
			"text": "Your final act. You have the opportunity to restructure the civil service in a way that embeds your administrations priorities so deeply into the bureaucratic architecture that no successor can easily undo them. Your team calls it institutional legacy. Critics call it a slow coup.",
			"b1": "Do it. Systems outlast leaders. If the system carries your values forward then your work survives.",
			"b2": "Leave the institutions as you found them or better. The system belongs to everyone, not to you.",
			"e1": true, "c1": {"approval": -10, "power": 25},
			"e2": false, "c2": {"approval": 20, "power": -15}
		}
	]
