ARG SEMAPHORE_VERSION=v2.20.26
FROM semaphoreui/semaphore:${SEMAPHORE_VERSION}

# Python libraries for Ansible modules that run on the Semaphore controller
# (delegate_to: localhost), installed into Semaphore's Ansible virtualenv.
COPY requirements.txt /tmp/requirements.txt
RUN python3 -m pip install --no-cache-dir -r /tmp/requirements.txt

# Fail the build if a required library cannot be imported by Ansible's Python.
RUN python3 -c "import proxmoxer, requests, kubernetes, yaml"
