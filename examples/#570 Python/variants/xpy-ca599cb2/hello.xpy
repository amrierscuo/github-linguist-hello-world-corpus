"""
Print a greeting.

Antelope builds hello from hello.xpy by prepending its Python templates.
"""


def greeting(name):
    return "Hello, " + name + "!"


if __name__ == "__main__":
    print(greeting("World"))
