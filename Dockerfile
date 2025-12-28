FROM --platform=linux/amd64 registry.access.redhat.com/ubi9/ubi-minimal
# Install dependencies
RUN microdnf install -y tar gzip \
    && microdnf clean all
# Download and install Temurin OpenJRE 21
COPY OpenJDK21U-jre_x64_linux_hotspot_21.0.8_9.tar.gz /tmp/jre.tar.gz 
RUN mkdir -p /opt/java/openjdk && \
    tar -xzf /tmp/jre.tar.gz --strip-components=1 -C /opt/java/openjdk && \
    rm -f /tmp/jre.tar.gz
#Setting up java_home
ENV JAVA_HOME="/opt/java/openjdk"
ENV PATH="$JAVA_HOME/bin:$PATH"
RUN java -version
CMD ["java", "-version"]
