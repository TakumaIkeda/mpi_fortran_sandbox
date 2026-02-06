program main
  implicit none

  include 'mpif.h'

  integer :: nnodes
  integer :: nid
  integer :: ierr
  integer, allocatable :: arr(:)

  call mpi_init(ierr)
  call mpi_comm_size(mpi_comm_world,nnodes,ierr)
  call mpi_comm_rank(mpi_comm_world,nid,ierr)

  allocate(arr(nnodes))

  print *, "Hello, World! I am ", nid, " of ", nnodes
  arr(nid+1) = nid*10
  ! allgather
  call mpi_allgather(MPI_IN_PLACE, 0, MPI_DATATYPE_NULL, &
                     arr, 1, MPI_INTEGER, mpi_comm_world, ierr)

  if (nid == 0) then
    print *, "Gathered array:"
    print *, arr
  end if

  deallocate(arr)

  call mpi_finalize(ierr)

end program main