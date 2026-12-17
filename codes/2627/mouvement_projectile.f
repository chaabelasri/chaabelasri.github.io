      program main
      !d‚calartion des variables
       double precision V0, Vx, Vy, X, Y, X0,Y0
       double precision V0x, V0y
       double precision temps, Tmax , dt
       double precision g, alpha, R, Hmax
       double precision Hth
       integer i
      
      !Lecture des donn‚es
      write (*,*) 'Merci de saisir V0:'
      read(*,*) V0
      write (*,*) 'Merci de saisir alpha:'
      read(*,*) alpha
      write (*,*) 'Merci de saisir dt:'
      read(*,*) dt
      
      !Calcul des params
       g  = 9.81d0
       V0x= V0 * cos( alpha * 3.14159d0 / 180 )
       V0y= V0 * sin( alpha * 3.14159d0 / 180 )
       X0 = 0.d0
       Y0 = 0.d0

       open (45, file="data.txt")
       write(45,*) x0,y0
       i = 1
       Hmax = Y0
       temps = 0.d0
      !Boucle de temps
       do while ( i .NE. 2 )
         temps = temps +dt
          x= x0 + V0x*dt
          y = y0 + V0y*dt
          Vx = V0x
          Vy = V0y - g*dt

          ! Mise … jours
          x0 = x
          y0= y
          V0x = Vx
          V0y = Vy
          
          ! Hauteur maximale
          if( Y .GT. Hmax ) Hmax = Y

          write(45,*) x,y
          if( y .LE. 0.d0) exit
       enddo

       ! Calculs des valeurs th‚oriques
       Hth = V0*V0 *(sin (alpha * 3.14159d0 / 180))**2
       Hth = Hth/(2.d0 * g)
       R = X
       write(*,*) '=================='
       write(*,*) 'Hth=',Hth
       write(*,*) 'Hmax=',Hmax
       write (*,*) 'R =', R
       write (*,*) 'Temps max=', Temps
      ! Affichage des r‚sultats
      
      
      
      
      pause
      end
      !========== les soubroutines et les fonctions============
      
