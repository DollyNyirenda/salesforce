public with sharing class LearnApex {
   public static void runCodeSample() {
    String name = 'Dolly';
    Integer age = 20;
    Decimal amount = 10;
    System.debug('My name is ' + name + ' and I am ' + age + ' years old.');
    System.debug('I have $' + amount + ' in my bank account.');

    List<String> IsFruit = new List<String>();
    IsFruit.add('Apple');
    IsFruit.add('Banana');
    IsFruit.add('Orange');

    Set<String> setFruit = new Set<String>();
    setFruit.add('Apple');
    setFruit.add('Banana');
    setFruit.add('Orange'); 

    System.debug('IsFruit' + IsFruit);
    System.debug('setFruit' + setFruit);    
    
    Map<Integer, String> mapFruits = new Map<Integer, String>();
    mapFruits.put(1, 'Apple');
    mapFruits.put(2, 'Banana');
    mapFruits.put(3, 'Orange');
    mapFruits.put(4, 'Coconut');
    mapFruits.put(5, 'Pineapple');
    mapFruits.put(6, 'Mango');  
    System.debug('mapFruits' + mapFruits);

   //loop for
   for (String fr : IsFruit){
    System.debug('fr' + fr);
   }
   for(String fr : setFruit) {
    System.debug('fr' + fr);
   }
   for(Integer key : mapFruits.keySet()) {)
    System.debug('key' + key);
    System.debug('mapFruits' + mapFruits.get(key));
   }
   
   }
}