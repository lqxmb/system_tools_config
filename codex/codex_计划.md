# codex 计划

## 配置control版本

```
现在创建deb之前。需要
sed -i 's/^Version:.*/Version: 0.2.6/' debian/control
改成control直接读取~/Tool/code-version-manager/VERSION，版本还是保留0.2.6,在~/Tool/code-version-manager/CHANGELOG.rst补充更新内容就行
```

## 根据代码改动更新 CHANGELOG.rst

```
 请根据上一版本发布以来的 Git 代码变更，更新 `CHANGELOG.rst`。  
 在文件顶部新增下一版本的更新记录，并按照现有格式整理以下内容：
 - 新增功能
 - 问题修复
 - 功能改进
 - 其他重要变更 请先查看相关提交记录和代码差异，确保内容准确，不要虚构变更。保留已有历史记录，不修改旧版本内容，并沿用项目现有的版本命名和文档格式。
```

## 编写项目AGENTS.md文件

```
通读当前项目，把你学到的关于项目的信息保存到AGENTS.md文件里。用中文，格式要清晰
```
