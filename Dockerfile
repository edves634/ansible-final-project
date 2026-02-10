FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    openssh-server \
    sudo \
    python3 \
    python3-apt \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Создаем пользователя ansible
RUN useradd -m -s /bin/bash ansible && \
    echo 'ansible:password123' | chpasswd && \
    usermod -aG sudo ansible

# Настраиваем sudo без пароля
RUN echo 'ansible ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/ansible && \
    chmod 0440 /etc/sudoers.d/ansible

# Настраиваем SSH
RUN mkdir -p /var/run/sshd && \
    ssh-keygen -A && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
