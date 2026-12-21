update STORITEV set TARIFA_ID=12 -- nova tarifa 
where TARIFA_ID=19   -- stara tarifa
  and (VRSTA_STORITVE=1 OR
       VRSTA_STORITVE=2 OR
       VRSTA_STORITVE=3 OR
	   (VRSTA_STORITVE=5 AND STORITEV_ID in (7,72,106,115)))