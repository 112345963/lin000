const base = {
    get() {
        return {
            url : "http://localhost:8080/zaixiantushujieyue/",
            name: "zaixiantushujieyue",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/zaixiantushujieyue/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "在线图书借阅系统"
        } 
    }
}
export default base
