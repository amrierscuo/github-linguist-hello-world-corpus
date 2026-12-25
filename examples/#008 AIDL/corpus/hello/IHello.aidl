package corpus.hello;

// Binder contract: the greeting is a constant shared by client and server.
interface IHello {
    const String GREETING = "Hello, World!";
    String getGreeting();
}
