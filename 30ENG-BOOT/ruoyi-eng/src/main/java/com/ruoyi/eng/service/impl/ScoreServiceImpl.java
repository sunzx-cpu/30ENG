package com.ruoyi.eng.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.eng.mapper.ScoreMapper;
import com.ruoyi.eng.domain.Score;
import com.ruoyi.eng.service.IScoreService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;

/**
 * 评分Service业务层处理
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class ScoreServiceImpl extends ServiceImpl<ScoreMapper, Score> implements IScoreService
{
    @Autowired
    private ScoreMapper scoreMapper;

    /**
     * 查询评分
     * 
     * @param id 评分主键
     * @return 评分
     */
    @Override
    public Score selectScoreById(Long id)
    {
        return scoreMapper.selectScoreById(id);
    }

    /**
     * 查询评分列表
     * 
     * @param score 评分
     * @return 评分
     */
    @Override
    public List<Score> selectScoreList(Score score)
    {
        return scoreMapper.selectScoreList(score);
    }

    /**
     * 新增评分
     * 
     * @param score 评分
     * @return 结果
     */
    @Override
    public int insertScore(Score score)
    {
        score.setCreateTime(DateUtils.getNowDate());
        return scoreMapper.insertScore(score);
    }

    /**
     * 修改评分
     * 
     * @param score 评分
     * @return 结果
     */
    @Override
    public int updateScore(Score score)
    {
        score.setUpdateTime(DateUtils.getNowDate());
        return scoreMapper.updateScore(score);
    }

    /**
     * 批量删除评分
     * 
     * @param ids 需要删除的评分主键
     * @return 结果
     */
    @Override
    public int deleteScoreByIds(Long[] ids)
    {
        return scoreMapper.deleteScoreByIds(ids);
    }

    /**
     * 删除评分信息
     * 
     * @param id 评分主键
     * @return 结果
     */
    @Override
    public int deleteScoreById(Long id)
    {
        return scoreMapper.deleteScoreById(id);
    }
}
