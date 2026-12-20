Most of the metrics that have been shown to be effective in predicting method-level bugginess in the past are defined as follows:

* Lines of Code (LC or LoC): Size, also known as lines of code (LC), is the most popular, easy to measure, and most effective code metric for estimating software maintenance. The use of LC as a proxy for maintenance is so prevalent that dedicated studies focus entirely on LC and its correlation with other quality metrics. LC has been extensively studied for bug prediction, fault localization, and finding vulnerabilities.
* McCabe (MA): McCabe, also known as cyclomatic complexity, is another very popular metric that indicates the number of independent paths, and thus the logical complexity of a program. Intuitively, components with high McCabe values are more bug-prone. McCabe has been studied extensively to find bugs and locate suspicious code, to understand its correlation with code quality, and to leverage its value for test generation methods, such as structured testing (path testing). McCabe can be calculated as 1 + #predicates.
* McClure (ML): McClure was proposed as an improvement over McCabe. Unlike McCabe, McClure considers the number of control variables and the number of comparisons in a predicate, which is not supported by McCabe. Intuitively, a predicate with multiple comparisons and multiple control variables would be more complex, and thus more bug-prone, than a predicate with only one comparison or only a single control variable.
* Nested Block Depth (NBD): McCabe and McClure do not consider nested depth. According to these metrics, there is no difference between two code snippets containing two identical for loops if they are arranged serially or nested. NBD has been studied alongside McCabe and McClure to alleviate this issue.
* Proxy Indentation (PI): Since McCabe-like complexity measures require a language-specific parser (for finding the predicates), the Proxy Indentation metric was proposed as a proxy for McCabe-like complexity metrics. It was shown that, for measuring complexity, indentation measurement can perform very similarly to more complex measurements such as McCabe, without requiring a language-specific parser. Indentation measurement is done for each line, and then an aggregated value is calculated for the whole program component (e.g., a method). It was shown that the standard deviation as an aggregated value outperforms the mean, median, or max.
* Fan-out (FO): This metric calculates the total number of methods called by a given method. This provides an estimate of the coupling—i.e., dependency of a particular method on other methods. It is observed that code components that are highly coupled are less maintainable and bug-prone.
* Readability (R): This metric combines different code features to calculate a single value for estimating code readability. We used the readability metric, which generates a readability score for a given method. The readability scores range from 0 to 1, specifying least readable code to most readable code, respectively. It was concluded that this metric has a significant level of correlation with defects, code churn, and self-reported stability.
* Halstead Metrics: The Halstead code metrics contain seven measures based on the number of operators and operands in a component. These metrics have been used in different research, such as measuring code complexity perceived by developers, calculating the complexity of software maintenance tasks, finding their correlation with indentation measures, and estimating software readability.
* Maintainability Index (MI): The Maintainability Index has been introduced for measuring the maintainability of a software system. This metric has evolved and was adopted by popular tools like Visual Studio. MI can be calculated as: 171 − 5.2 ∗ ln(HalsteadVolume) − 0.23 ∗ (McCabe) − 16.2 ∗ ln(LoC)

Briefly, they're described as:

* LC: Number of source code lines without comments and blank lines
* MA: Number of independent paths (logical complexity)
* ML: Number of control variables and number of comparisons in a predicate
* NBD: Counts the depth of the most nested block
* PI: Counts indentation of source code lines
* FO: Counts the total number of methods called by a given method
* R: Measures the readability of the code in the range of 0-1 (least to most)
* Difficulty (D) 'Halstead Metric': Measures the difficulty of the program to write or understand the code
* Effort (E) 'Halstead Metric': Determines the required effort for developing/maintaining the code
* MI: Measures how maintainable the code is



Are source code metrics good indicators of bugginess and bug severity? Conclusion summary:

* Selected code metrics showed high performance in identifying the bugginess of methods in both datasets, and on both the aggregated datasets and the individual projects. Lines of Code, Maintainability Index, Fan-out, and Effort metrics have the best performance, while Proxy Indentation and Nested Block Depth have the worst performance.
* None of the selected code metrics show promising results in distinguishing bug severity. While Difficulty and Effort metrics perform best on the aggregated datasets, Maintainable Index and Proxy Indentation perform worst. 
* Although the Line of Code metric has the best performance in distinguishing bugginess of the methods, it has the worst performance in finding bug severity in both the aggregated datasets and the individual projects.



\------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------



Static code analysis techniques refer to the automated methods used to analyze software code without executing it. Some common techniques for static code analysis are:

* Syntax Analysis: Parses the code to look for syntax mistakes, such as omitted semicolons or parentheses, and to make sure the code complies with the language's rules.
* Data flow analysis: Analyzes how data moves through the code, spotting potential data-related problems like uninitialized variables or null pointer dereference.
* Control flow analysis: Examines how the program's control flow functions, discovering problems such as inaccessible code, endless loops, and code paths that are never executed.
* Abstract Interpretation: Building an abstract model of the code is the first step in this technique, which is then used to search for potential issues like division by zero or buffer overflow.
* Pattern Matching: Looks for patterns or guidelines that point to specific coding issues, including SQL injection or cross-site scripting.
* Code Metrics (to measure code complexity, cohesion, and coupling): Spot potential problems like poor performance or maintainability.



Dynamic code analysis approaches are ways to examine software code while it is running and being observed for behavior. Typical methods for dynamic code analysis include:

* Code Profiling: Involves monitoring the performance traits of the code as it runs, including memory consumption, CPU utilization, and the amount of time spent in each function or method.
* Memory Debugging: The process of identifying and resolving memory-related problems, such as memory leaks, buffer overflows, and null pointer dereferences, while they are still in progress.
* Fuzz Testing: Involves injecting random or invalid inputs into the code during runtime to detect potential issues such as crashes, hangs, or unexpected behavior.
* Taint Analysis: Involves tracking the flow of input data through the code to identify potential security vulnerabilities such as SQL injection or cross-site scripting.
* Dynamic Symbolic Execution: This technique involves generating inputs that explore all possible execution paths of the code, allowing the detection of issues such as dead code or code paths that are not covered by existing tests.
* Code Coverage Analysis: This technique involves measuring the code coverage of tests during runtime, which can help identify untested code paths or areas that need further testing.



Conclusions:

* Static analysis was particularly effective in detecting defects related to code quality, such as syntax errors, unused variables, and inconsistent code formatting. It was also useful in detecting security vulnerabilities and potential performance issues. However, static analysis had limitations in detecting defects related to program logic and behavior, such as null pointer exceptions, infinite loops, and race conditions.
* Dynamic analysis, on the other hand, was particularly effective in detecting defects related to program logic and behavior, such as runtime errors, exceptions, and unexpected behavior. It was also useful in detecting issues related to performance, such as slow-running code and memory leaks. However, dynamic analysis had limitations in detecting defects related to code quality, such as syntax errors and formatting issues.
* To ensure high-quality software, it is recommended to use both techniques in combination. Static analysis should be used during the development phase to detect issues related to code quality, security, and potential performance issues. Dynamic analysis should be used during the testing phase to detect defects related to program logic and behavior, performance issues, and unexpected behavior. 

