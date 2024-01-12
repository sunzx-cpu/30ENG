package com.ruoyi.eng.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.eng.domain.Score;

/**
 * 评分Mapper接口
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
public interface ScoreMapper extends BaseMapper<Score>
{
    /**
     * 查询评分
     * 
     * @param id 评分主键
     * @return 评分
     */
    public Score selectScoreById(Long id);

    /**
     * 查询评分列表
     * 
     * @param score 评分
     * @return 评分集合
     */
    public List<Score> selectScoreList(Score score);

    /**
     * 新增评分
     * 
     * @param score 评分
     * @return 结果
     */
    public int insertScore(Score score);

    /**
     * 修改评分
     * 
     * @param score 评分
     * @return 结果
     */
    public int updateScore(Score score);

    /**
     * 删除评分
     * 
     * @param id 评分主键
     * @return 结果
     */
    public int deleteScoreById(Long id);

    /**
     * 批量删除评分
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteScoreByIds(Long[] ids);
}
