import 'package:flutter/material.dart';

class doctor1 extends StatefulWidget {
  const doctor1({Key? key}) : super(key: key);

  @override
  State<doctor1> createState() => _doctor1State();
}

class _doctor1State extends State<doctor1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 20,
        ).copyWith(top: 60),
        children: [
          Row(
            children: [
              Container(
                height: 200,
                width: 150,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('images/image2.png', fit: BoxFit.cover)),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DR stefini albert',
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      Text('Heart Speacilist'),
                      Row(
                        children: [
                          Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.orange.shade200,
                              ),
                              child: Icon(
                                Icons.mail,
                                color: Colors.orange,
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.pink.shade200,
                              ),
                              child: Icon(
                                Icons.phone,
                                color: Colors.pink,
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey,
                              ),
                              child: Icon(Icons.video_call)),
                          SizedBox(
                            width: 10,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Text('About',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          SizedBox(
            height: 30,
          ),
          Text(
            'Dr stefini is a cardiologist bnjdjdjfndfbngfnfjnvfjbnfjbfgnffekrenjdbfdjfdjfjdfndfdfndjfdfndfndjjfdfkdmfiebvdhdbfvdbvdvbvbdhbvdbhvhvbdhvbdjvdkfd',
            style: TextStyle(fontSize: 20),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Address',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Icon(Icons.location_city),
                        Icon(Icons.arrow_back),
                        SizedBox(width: 20),
                        Expanded(
                          child: Text(
                            'House #2,road 5 green road, banglore',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                          'Daily practice',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 20),
                        Row(children: [
                          Icon(Icons.lock_clock),
                          SizedBox(
                            width: 20,
                          ),
                          Text('MOnday-Friday\n7-9',
                              style: TextStyle(fontSize: 18)),
                          SizedBox(height: 20),
                        ]),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'images/image2.png',
                        height: 200,
                        width: 150,
                        fit: BoxFit.cover,
                      )))
            ],
          )
        ],
      ),
    );

    return Container();
  }
}
