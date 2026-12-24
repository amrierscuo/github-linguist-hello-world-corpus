# 0591: ROS Interface: `.srv`

ROS service interface with request and response separated by ---.

Origin: original example written for the role of this suffix.

Main artifact: `hello.srv`.

Planned check, from the variant folder:

```text
rosidl_adapter.parser.parse_service_file("corpus_interfaces", Path("hello.srv"))
```

Expected result: fields request.audience/response.message; a real server could return Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://design.ros2.org/articles/interface_definition.html](https://design.ros2.org/articles/interface_definition.html)
