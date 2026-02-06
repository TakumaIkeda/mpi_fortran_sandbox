FROM ubuntu:24.04 as builder


RUN apt update && \
  apt install -y gfortran && \
  apt install -y openmpi-bin && \
  apt install -y libopenmpi-dev

COPY . /app
WORKDIR /app

ENV OMPI_ALLOW_RUN_AS_ROOT=1
ENV OMPI_ALLOW_RUN_AS_ROOT_CONFIRM=1
RUN mpif90 -o ./mpi_hello main.f90
CMD ["mpirun", "-np", "4", "./mpi_hello"]

# FROM ubuntu:24.04 as runner
# COPY --from=builder /app/mpi_hello /bin/mpi_hello
# CMD ["mpirun", "-n", "4", "/bin/mpi_hello"]