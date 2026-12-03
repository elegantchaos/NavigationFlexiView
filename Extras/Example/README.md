# Example

Open `Example.xcworkspace` in Xcode and run the shared **Example** scheme on Mac, iPhone, or iPad. The Xcode project links to the package at the root of this checkout.

Books and Series have an index and an item detail. Capture opens directly from the sidebar. The sidebar and index set their widths with `navigationSplitViewColumnWidth`. The app uses fictional sample data.

1. Open Books and select **The Lantern Archive**. Open Series and select **The Harbour Letters**.
2. Open **Capture**. At regular widths there should be two columns. On iPhone, the Capture screen should push directly from Browse.
3. Return to Books and Series to check their remembered selections. On iPhone, Back returns to Browse from Capture and from each index.
4. On Mac, resize the sidebar and index in Books. Switch to Capture, resize the sidebar again, then return to Books. Check that the sidebar follows the last resize and the index returns to its previous width.
