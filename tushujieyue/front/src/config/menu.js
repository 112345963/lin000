const menu = {
    list() {
        return [{
            "backMenu": [{
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除"],
                    "appFrontIcon": "cuIcon-form",
                    "buttons": ["新增", "查看", "修改", "删除"],
                    "menu": "用户",
                    "menuJump": "列表",
                    "tableName": "yonghu"
                }],
                "menu": "用户管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除"],
                    "appFrontIcon": "cuIcon-vipcard",
                    "buttons": ["新增", "查看", "修改", "删除"],
                    "menu": "图书分类",
                    "menuJump": "列表",
                    "tableName": "tushufenlei"
                }],
                "menu": "图书分类管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除", "查看评论", "借阅记录"],
                    "appFrontIcon": "cuIcon-send",
                    "buttons": ["新增", "查看", "修改", "删除", "查看评论"],
                    "menu": "图书信息",
                    "menuJump": "列表",
                    "tableName": "tushuxinxi"
                }],
                "menu": "图书信息管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除", "审核", "借阅记录量", "首页总数", "首页统计", "续借记录", "归还记录"],
                    "appFrontIcon": "cuIcon-paint",
                    "buttons": ["查看", "修改", "删除", "审核", "借阅记录量", "首页总数", "首页统计"],
                    "menu": "借阅记录",
                    "menuJump": "列表",
                    "tableName": "tushujieyue"
                }],
                "menu": "借阅记录管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除"],
                    "appFrontIcon": "cuIcon-send",
                    "buttons": ["查看", "修改", "删除"],
                    "menu": "归还记录",
                    "menuJump": "列表",
                    "tableName": "tushuguihai"
                }],
                "menu": "归还记录管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除"],
                    "appFrontIcon": "cuIcon-wenzi",
                    "buttons": ["新增", "查看", "修改", "删除"],
                    "menu": "轮播图管理",
                    "tableName": "config"
                }],
                "menu": "系统管理"
            }],
            "frontMenu": [{
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除", "图书分类占比", "作者统计", "查看评论", "借阅记录"],
                    "appFrontIcon": "cuIcon-rank",
                    "buttons": ["查看", "借阅记录"],
                    "menu": "图书信息列表",
                    "menuJump": "列表",
                    "tableName": "tushuxinxi"
                }],
                "menu": "图书信息模块"
            }],
            "hasBackLogin": "是",
            "hasBackRegister": "否",
            "hasFrontLogin": "否",
            "hasFrontRegister": "否",
            "roleName": "管理员",
            "tableName": "users"
        }, {
            "backMenu": [{
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除", "审核", "借阅记录量", "首页总数", "首页统计", "归还记录"],
                    "appFrontIcon": "cuIcon-paint",
                    "buttons": ["查看", "续借记录", "归还记录", "修改"],
                    "menu": "借阅记录",
                    "menuJump": "列表",
                    "tableName": "tushujieyue"
                }],
                "menu": "借阅记录管理"
            }, {
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除"],
                    "appFrontIcon": "cuIcon-send",
                    "buttons": ["查看"],
                    "menu": "归还记录",
                    "menuJump": "列表",
                    "tableName": "tushuguihai"
                }],
                "menu": "归还记录管理"
            }],
            "frontMenu": [{
                "child": [{
                    "allButtons": ["新增", "查看", "修改", "删除", "查看评论", "借阅记录"],
                    "appFrontIcon": "cuIcon-rank",
                    "buttons": ["查看", "借阅记录"],
                    "menu": "图书信息列表",
                    "menuJump": "列表",
                    "tableName": "tushuxinxi"
                }],
                "menu": "图书信息模块"
            }],
            "hasBackLogin": "否",
            "hasBackRegister": "否",
            "hasFrontLogin": "是",
            "hasFrontRegister": "是",
            "roleName": "用户",
            "tableName": "yonghu"
        }]
    }
}
export default menu;
