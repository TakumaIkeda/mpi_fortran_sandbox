program main
  implicit none

  include 'mpif.h'

  integer :: nnodes
  integer :: nid
  integer :: ierr

  call mpi_init(ierr)
  call mpi_comm_size(mpi_comm_world,nnodes,ierr)
  call mpi_comm_rank(mpi_comm_world,nid,ierr)

  print *, "Hello, World! I am ", nid, " of ", nnodes

  call mpi_finalize(ierr)

end program main