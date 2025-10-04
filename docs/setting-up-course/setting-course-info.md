After you create a course, you can begin editing and setting up your course.
When you make changes, remember to select **Save Changes** to save your work.

![Save changes](img/save-changes.png)

## Steps

![Course Settings menu](img/settings-menu.png)

Open the **Settings** menu, select **Schedule & Details,** and find the
**Introducing Your Course** section.

![Introducing Your Course](img/settings-introducting.png)

### Course Representative Image

In the **Course Card Image** field, select **Upload Course Card Image**, and
then follow the prompts to find and upload your image.

### Course About Video (Optional)

![Set course About video](img/settings-course-about-video.png)

To upload a course About video, follow these steps:

1.  Upload the video file to YouTube. When the file is uploaded, copy the code
    that appears between **watch?v=** and **&feature** in the URL. This code is
    the YouTube video ID.

    !!! example

        In the following URL, **B-EFayAA5_0** is the code.

        `https://www.youtube.com/watch?v=B-EFayAA5_0&feature=you.tube`

2.  In the **Course Introduction Video** field, enter the YouTube video ID that
    you copied in step 1. When you add the code, the video automatically loads
    in the video box.
3.  Select **Save Changes**
4.  View your course About page to test how the video will appear to learners

### Course Description

#### Short Description

Enter your course short description in the **Course Short Description** field

#### Long Description, "What You Will Learn", Skill Prerequisites, Syllabus, and Course Staff Information

-   The **Course Overview** field contains a raw HTML template with placeholders
    for your course content.
-   Overwrite the field content with information for your course, following the
    below template. Do not edit HTML tags.
-   To test how the description will appear to learners, locate the text that
    follows the **Course Overview** field, and then select **your course summary
    page**.

```html
<section class="about">
    <h2>About This Course</h2>
    <p>
        Include your long course description here. The long course description
        should contain 150-400 words.
    </p>

    <p>
        This is paragraph 2 of the long course description. Add more paragraphs
        as needed. Make sure to enclose them in paragraph tags.
    </p>
</section>

<section class="learn">
    <h2>What You Will Learn</h2>
    <ul>
        <li>
            Describe the skills and knowledge learners will acquire in an
            itemized list.
        </li>
    </ul>
</section>

<section class="prerequisites">
    <h2>Requirements</h2>
    <ul>
        <li>
            Add information about the skills and knowledge students need to take
            this course.
        </li>
    </ul>
</section>

<section class="syllabus">
    <h2>Syllabus</h2>
    <ul>
        <li>Content covered in your couse, organized by by week or module.</li>
    </ul>
</section>

<section class="course-staff">
    <h2>Instructors</h2>
    <article class="teacher">
        <div class="teacher-image">
            <img
                src="/static/images/placeholder-faculty.png"
                alt="Course Staff Image #1"
            />
        </div>

        <div class="teacher-info">
            <h3>Staff Member #1</h3>
            <p>Biography of instructor/staff member #1</p>
        </div>
    </article>

    <article class="teacher">
        <div class="teacher-image">
            <img
                src="/static/images/placeholder-faculty.png"
                alt="Course Staff Image #2"
            />
        </div>

        <div class="teacher-info">
            <h3>Staff Member #2</h3>
            <p>Biography of instructor/staff member #2</p>
        </div>
    </article>
</section>

<section class="faq">
    <section class="responses">
        <h2>Frequently Asked Questions</h2>
        <article class="response">
            <h3>What web browser should I use?</h3>
            <p>
                The Open edX platform works best with current versions of
                Chrome, Edge, Firefox, Internet Explorer, or Safari.
            </p>
            <p>
                See our
                <a href="#">list of supported browsers</a>
                for the most up-to-date information.
            </p>
        </article>

        <article class="response">
            <h3>Question #2</h3>
            <p>Your answer would be displayed here.</p>
        </article>
    </section>
</section>
```

#### Subject Guidelines and Difficulty Level

In the **Other Course Settings** field, paste a JSON dictionary that include the
following information:

-   Course duration (weeks)
-   The course difficulty: **Introductory**, **Intermediate**, or **Advanced**
-   Course subject(s)

    Select from the following list:

    -   Machine Learning
    -   Deep Learning
    -   Computer Vision
    -   Natural Language Processing
    -   Data Science
    -   Data Visualization
    -   Data Analysis
    -   Python Programming
    -   Internet Of Things

    If the subject you need is not listed above, please feel free to
    [contact us](../index.md#need-more-help) for assistance.

```json
{
    "duration": 4,
    "level": "Introductory",
    "subjects": ["Deep Learning", "Computer Vision"]
}
```
