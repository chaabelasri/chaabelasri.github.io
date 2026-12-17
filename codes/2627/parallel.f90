program test
	use omp_lib
	integer:: i
	integer, parameter:: n = 10000000
	double precision :: s
	double precision, allocatable:: tab(:)
	
	allocate( tab(n))
	
	
	write(*,*) 'Calcul séquentiel --------'
	s= 0.d0
	call cpu_time(t1)
	do i = 1, n
		s = s + cos(i*1.d0)*sin(dble(i))
		!tab(i) = cos(i*1.d0)*sin(dble(i))
	enddo 
	call cpu_time(t2)
	
	write(*,*) 'La somme est', s
	write(*,*) 'Le temps écoulé est:', t2-t1
	
	
	
	write(*,*) 'Calcul parallel --------'
	s= 1.d0
	t1 = omp_get_wtime()
	!$omp parallel do 
	do i = 1, n
		s=  max (sin(i*1.d0)*sin(dble(i)), 5 )
		!tab(i) = cos(i*1.d0)*sin(dble(i))
	enddo 
	!$omp end parallel do
	t2 = omp_get_wtime()
	
	write(*,*) 'La somme est', s
	write(*,*) 'Le temps écoulé est:', t2-t1	
	
	
	write(*,*) 'Calcul parallel corrigé --------'
	s= 0.d0
	t1 = omp_get_wtime()
	!$omp parallel do  
	do i = 1, n
		tab(i) = cos(i*1.d0)*sin(dble(i))
	enddo 
	!$omp end parallel do
	do i=1,n
		s = s + tab(i)
	enddo
	t2 = omp_get_wtime()
	
	write(*,*) 'La somme est', s
	write(*,*) 'Le temps écoulé est:', t2-t1		
end