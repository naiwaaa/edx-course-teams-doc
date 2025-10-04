Supporting [Jupyter](https://jupyter.org/) is a killer feature for online
courses. Many lessons, tutorials, whole courses, and even books are written
using only Jupyter. Thus, our Open edX platform allows course creators to create
an online course using content originally written as Jupyter Notebook.

## Embedding Jupyter Notebook in Course Content

The `embed_notebook` XBlock can embed the content dynamically from a publicly
available Jupyter notebook (e.g., on GitHub). It can reduce duplicated content
between the notebooks and your course, much less copy-and-paste.

![Notebook Embedder](./img/notebook-embedder.png)

### Steps

1.  In the Open edX Studio, go to the course you would like to add this XBlock
    in
2.  Under `Settings` at the top, select `Advanced Settings`
3.  In the `Advanced Module List`, add: `"embed_notebook"`

    !!! warning

        Please ensure there is a comma after the second to last entry, and no
        comma exists after the last entry

    ![Notebook Advanced Settings](./img/notebook-advanced-settings.png)

4.  Select `Save`

The XBlock can now be added to a unit by selecting `Jupyter Notebook Embedder`
from the `Advanced` component menu. A demo is available at
<https://www.youtube.com/watch?v=K8jhWgQnxvI>

![Notebook Advanced Unit](./img/notebook-advanced-unit.png)

### XBlock Settings

If you only provide the notebook URL, the XBlock will display the entire
notebook. However, showing the whole notebook in one unit may produce a clunky
user experience. Thus, you can divide the notebook into several units by
displaying only some parts in the notebook. You can achieve this by using the
`Start Tag` and `End Tag` settings. After choosing these tags, you may want to
adjust the XBlock height to fit the content length. If you have images embedded
in markdown cells, you can provide the absolute path to the images directory in
your notebook repo to ensure that they are properly shown.

-   `Images Directory URL`: URL to the images directory
-   `Start Tag`:
    -   If not supplied, it displays the notebook from the beginning
    -   If supplied, it displays the notebook starting from the first cell that
        contains this text.
-   `End Tag`:
    -   If not supplied, it will end at the end of the notebook.
    -   If supplied, it will end at the first cell that containts this text
        (exclusive).

!!! example

    - Jupyter Notebook URL: `https://raw.githubusercontent.com/jakevdp/PythonDataScienceHandbook/master/notebooks/02.08-Sorting.ipynb`
    - Images Directory URL: `https://raw.githubusercontent.com/jakevdp/PythonDataScienceHandbook/master/notebooks/figures/`
    - Start Tag: `Sorting Array`
    - End Tag: `Fast Sorting`
    - Display height: `1000`

## Openning Jupyter Notebook in Google Colab

The `lauch_notebook` XBlock provides a button that will open a new tab to the
provided notebook URL. If the link is a GitHub link, it will reformat it to a
Google Colab link, otherwise, it leaves the URL as is. The course creators can
enter optional instructions or a summary that will be displayed above the link.

![Notebook Launcher](./img/notebook-launcher.png)

### Steps

1.  In the Open edX Studio, go to the course you would like to add this XBlock
    in
2.  Under `Settings` at the top, select `Advanced Settings`
3.  In the `Advanced Module List`, add: `"launch_notebook"`

    !!! warning

        Please ensure there is a comma after the second to last entry, and no
        comma exists after the last entry

4.  Select `Save`

The XBlock can now be added to a unit by selecting `Jupyter Notebook Launcher`
from the `Advanced` component menu. A demo is available at
<https://www.youtube.com/watch?v=ddZDNW_g-v4>
