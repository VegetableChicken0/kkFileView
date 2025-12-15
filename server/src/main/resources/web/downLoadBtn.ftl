<style>
    #downLoadDiv{
        width: 100px;
        height: 30px;
        line-height: 30px;
        border-radius: 20px;
        background: #FFFF00;
        color: black;
        text-align: center;
    }
</style>

<a href='#' style="position:fixed; right: 30px; top: 100px; text-decoration: none; z-index: 99999; " id="download" >
    <div id="downLoadDiv">下载</div>
</a>

<script type="text/javascript">
    var download = document.getElementById('download');
    var fileUrl = encodeURIComponent('${file.url}');
    var fileName = encodeURIComponent('${file.name}');
    console.log("Download URL:", fileUrl);
    console.log("File Name:", fileName);
    console.log("Download Disable:", ${downloadDisable});
    download.href = "${request.contextPath}/filedownload?url=" + fileUrl + "&fileName=" + fileName;
    var downLoadDiv = document.querySelector("#downLoadDiv");
    if(${downloadDisable} == 1){
        downLoadDiv.style.display = 'none';
    }
</script>