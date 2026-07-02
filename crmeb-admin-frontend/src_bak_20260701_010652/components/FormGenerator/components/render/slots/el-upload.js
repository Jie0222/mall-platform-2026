export default {
  'list-type': (h, conf, key) => {
    const list = [];
    const config = conf.__config__;
    if (conf['list-type'] === 'picture-card') {
      list.push(<el-icon><Plus /></el-icon>);
    } else {
      list.push(
        <el-button type="primary" icon={Upload}>
          {config.buttonText}
        </el-button>,
      );
    }
    if (config.showTip) {
      list.push(
        <div slot="tip" class="el-upload__tip">
          只能上传不超过 {config.fileSize}
          {config.sizeUnit} 的{conf.accept}文件
        </div>,
      );
    }
    return list;
  },
};
