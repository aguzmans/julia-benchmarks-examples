ARG JULIA_VERSION=1.10
FROM julia:${JULIA_VERSION}

WORKDIR /work

# Resolve dependencies in their own layer so source edits do not re-download them.
COPY Project.toml /work/Project.toml
COPY src /work/src
RUN julia --project=/work -e 'using Pkg; Pkg.instantiate()'

COPY . /work

ENV JULIA_NUM_THREADS=4
CMD ["julia", "--project=/work", "--threads=4", "/work/scripts/run_benchmarks.jl"]
