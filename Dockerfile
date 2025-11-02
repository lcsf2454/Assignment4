# use python image
FROM python:3.14-slim

# set directory
WORKDIR /app

# copy requirements 
COPY requirements.txt .

# install dependencies
RUN pip install -r requirements.txt

# copy the rest of the app
COPY . .

# expose port 5000
EXPOSE 5000

# run the app
CMD ["python", "assignment4.py"]
