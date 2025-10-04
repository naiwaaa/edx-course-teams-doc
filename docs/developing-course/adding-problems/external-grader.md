An external grader is a service that receives learner responses to a problem,
processes those responses, and returns feedback and a problem grade to the Open
edX platform. An external grader is particularly useful for software programming
courses where learners are asked to submit complex code.

For more information about the External Grader problem, see the
[External Grader](https://edx.readthedocs.io/projects/edx-partner-course-staff/en/latest/exercises_tools/external_graders.html)
section in the official Open edX documentation.

## Example

-   Correct answer:

    ![Programming Assignment - Correct Answer](./img/correct-answer.png)

-   Answer with compiled error:

    ![Programming Assignment - Compiled Error](./img/error-answer.png)

The open learning XML (OLX) markup for this example problem follows.

```xml
<problem>
  <coderesponse queuename="openedx">
    <label>Implement <strong>sigmoid</strong> function.</label>
    <textbox rows="10" cols="80" mode="python" tabsize="4"/>
    <codeparam>
      <initial_display>
def sigmoid(x):
    """
    Computes sigmoid of `x` element-wise

    Parameters
    ----------
    x : list
        A list of `float`.

    Returns
    -------
    out : list A list with the same length and type as `x`.

    Examples
    --------
    >>> sigmoid([0.0, 1.0, 50.0, 100.0])
    [0.5, 0.7310586, 1.0, 1.0]

    # put your code here

      </initial_display>
      <answer_display>
def sigmoid(x): pass
      </answer_display>
      <grader_payload>
{"problem": "sigmoid"}
      </grader_payload>
    </codeparam>
  </coderesponse>
  <text>
    <div>
      <b>Note:</b>
      <p>Depending on where, and how frequently, you round during this function,
      your answers may be off a few cents in either direction. Try rounding as
      few times as possible in order to increase the accuracy of your result.</p>
    </div>
  </text>
</problem>
```

## External Grader Workflow

![External Grader Workflow](./img/overview.png)

## External Grader Implementation

To implement the External Grader, follow these steps:

1. Fork the **Code Grader Demo** repository:

    - For Python 3:
      [Open edX Code Grader Demo in Python 3](https://git.sr.ht/~naiwaaa/edx-code-grader-demo-py3)
    - If you need support for a different programming language, please feel free
      to [contact us](../../index.md#need-more-help).

2. Follow instructions in the `README.md` file to implement your grader
3. Send us the built Docker image, we will deploy it to our server

!!! warning

    Sandboxing is not implemented yet. Thus, malicious codes can be executed
    without any warning. We will improve it in future releases.
