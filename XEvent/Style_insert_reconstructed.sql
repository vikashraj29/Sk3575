-- Reconstructed from ItemMasterImport_Daily0500.dtsx, Data Flow 'Insert Style'
-- The package has no literal INSERT. It uses an OLE DB Destination (table, fast load, TABLOCK, CHECK_CONSTRAINTS)
-- on [dbo].[Style] in WSS_APTOS, fed by the 'Pull Style' query run against me_wsl_01 (dbsvr1-ws-mtl,30001).
-- Source column names map 1:1 to destination columns, except: style_status_descr -> style_status_desc, color_long_desc -> Color_Long_Desc.
INSERT INTO WSS_APTOS.dbo.Style WITH (TABLOCK)
    (Division, DivisionLabel, DeptCode, Dept, Brand, BrandHierarchy, SubDept, SubDeptOrigin, SubDeptLabelOrigin,
    Class, ClassOrigin, ClassLabelOrigin, ClassLabelUpdate, hierarchy_group_id, style_id, style_code, long_desc,
    Color, ExtendedColorDesc, color_code, season_id, Report_Date, Create_Date, replenishable_flag, compare_at_retail,
    active_flag, style_status, style_status_desc, Color_Long_Desc, ReleaseDate, season_code)
SELECT
    Division, DivisionLabel, DeptCode, Dept, Brand, BrandHierarchy, SubDept, SubDeptOrigin, SubDeptLabelOrigin,
    Class, ClassOrigin, ClassLabelOrigin, ClassLabelUpdate, hierarchy_group_id, style_id, style_code, long_desc,
    Color, ExtendedColorDesc, color_code, season_id, Report_Date, Create_Date, replenishable_flag, compare_at_retail,
    active_flag, style_status, style_status_descr, color_long_desc, ReleaseDate, season_code
FROM (
Select Division,
       DivisionLabel,
	   DeptCode,
       DeptLabel as Dept,
       Brand,
	   BrandLabel as BrandHierarchy,
	   Case when Division=1 and Right(SubDept,2)=01 then SubString(SubDeptLabel,1,4) 
	        when Division=1 and Right(SubDept,2)=02 then SubString(SubDeptLabel,1,4)
			when Division=1 and Right(SubDept,2)=03 then SubString(SubDeptLabel,1,5) 
			when Division=1 and Right(SubDept,2)=04 then SubString(SubDeptLabel,1,4)
			when Division=1 and Right(SubDept,2)=05 then SubString(SubDeptLabel,1,7)
			when Division=1 and Right(SubDept,2)=06 then SubString(SubDeptLabel,1,6)
			when Division=1 and Right(SubDept,2)=07 then SubString(SubDeptLabel,1,11)
			when Division=1 and Right(SubDept,2)=08 then SubString(SubDeptLabel,1,10)
			when Division=1 and Right(SubDept,2)=09 then SubString(SubDeptLabel,1,13)
			when Division=1 and Right(SubDept,2)=10 then SubString(SubDeptLabel,1,12)
			when Division=2 and Right(SubDept,2)=01 then SubString(SubDeptLabel,1,4) 
	        when Division=2 and Right(SubDept,2)=02 then SubString(SubDeptLabel,1,6)
			when Division=2 and Right(SubDept,2)=03 then SubString(SubDeptLabel,1,4) 
			when Division=2 and Right(SubDept,2)=04 then SubString(SubDeptLabel,1,9)
			when Division=2 and Right(SubDept,2)=05 then SubString(SubDeptLabel,1,12)
			when Division=2 and Right(SubDept,2)=06 then SubString(SubDeptLabel,1,11)
			when Division=2 and Right(SubDept,2)=07 then SubString(SubDeptLabel,1,11)
			when Division=2 and Right(SubDept,2)=08 then SubString(SubDeptLabel,1,10)
			when Division=2 and Right(SubDept,2)=09 then SubString(SubDeptLabel,1,13)
			when Division=2 and Right(SubDept,2)=10 then SubString(SubDeptLabel,1,12)
			when Division=3 and Right(SubDept,2)=11 then Right(SubDeptLabel,5)
			when Division=3 and Right(SubDept,2)=12 then Right(SubDeptLabel,4)
			when Division=3 and Right(SubDept,2)=13 then Right(SubDeptLabel,9)
			when Division=3 and Right(SubDept,2)=14 then Right(SubDeptLabel,9)
			when Division=3 and Right(SubDept,2)=15 then Right(SubDeptLabel,4)
			when Division=3 and Right(SubDept,2)=16 then Right(SubDeptLabel,9)
			when Division=3 and Right(SubDept,2)=17 then Right(SubDeptLabel,10)
			when Division=3 and Right(SubDept,2)=19 then Right(SubDeptLabel,4)
			when Division=3 and Right(SubDept,2)=18 then Right(SubDeptLabel,6)
			when Division=3 and Right(SubDept,2)=99 then Right(SubDeptLabel,4)
			when Division=4 and Right(SubDept,2)=01 then Right(SubDeptLabel,5)
			when Division=4 and Right(SubDept,2)=02 then Right(SubDeptLabel,5)
			when Division=4 and Right(SubDept,2)=03 then Right(SubDeptLabel,4)
			when Division=4 and Right(SubDept,2)=04 then Right(SubDeptLabel,7)
			when Division=4 and Right(SubDept,2)=11 then Right(SubDeptLabel,5)
			when Division=4 and Right(SubDept,2)=16 then Right(SubDeptLabel,5)
			when Division=4 and Right(SubDept,2)=17 then Right(SubDeptLabel,10)
			when Division=4 and Right(SubDept,2)=18 then Right(SubDeptLabel,6)
			when Division=4 and Right(SubDept,2)=99 then Right(SubDeptLabel,4)
			else SubDeptLabel
			End as SubDept,
			SubDept as SubDeptOrigin,
			SubDeptLabel as SubDeptLabelOrigin,
		    Case when Division=4 and Right(Class,2)=02 then Right(ClassLabel,6) 
				 when Division<>4 and Right(Class,2)=02 then Right(ClassLabel,5)
				 when Division=4 and Right(Class,2)=03 then Right(ClassLabel,4)
				 when Division<>4 and Right(Class,2)=03 then Right(ClassLabel,6)
		    	 when Class='9-9-99-99-01' then Right(ClassLabel,5)
				 when Right(SubDept,2)=06 then Right(ClassLabel,6)
				 when Right(class,2)=01 and Right(SubDept,2) <> 06  and Class <> '9-9-99-99-01' then Right(ClassLabel,7)
				 when Right(Class,2)=04 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=05 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=06 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=07 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=08 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=09 and Right(SubDept,2) <> 06  then Right(ClassLabel,9)
				 when Right(Class,2)=10 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=11 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=12 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=13 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=15 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=16 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=17 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=18 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=19 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=20 and Right(SubDept,2) <> 06  then Right(ClassLabel,8)
				 when Right(Class,2)=40 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=41 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=42 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=43 and Right(SubDept,2) <> 06  then Right(ClassLabel,11)
				 when Right(Class,2)=44 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=45 and Right(SubDept,2) =03 then Right(ClassLabel,4)
				 when Right(Class,2)=46 and Right(SubDept,2) in (02,03) then Right(ClassLabel,7)
				 when Division=4 and Right(Class,2)=49 then Right(ClassLabel,5)
				 when Right(Class,2)=50  and Right(SubDept,2) <> 06  then Right(ClassLabel,3)
				 when Right(Class,2)=51 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=52 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Class='3-4-06-14-53' then Right(ClassLabel,4)
				 when Right(Class,2)=53 and Right(SubDept,2) <> 06  and Class <> '3-4-06-14-53' then Right(ClassLabel,9)
				 when Right(Class,2)=54 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=55 and Right(SubDept,2) <> 06  then Right(ClassLabel,9)
				 when Right(Class,2)=56  and Right(SubDept,2) <> 06 then Right(ClassLabel,7)
				 when Right(Class,2)=57 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=58 and Right(SubDept,2) <> 06  then Right(ClassLabel,10)
				 when Right(Class,2)=59 and Right(SubDept,2) <> 06  then Right(ClassLabel,10)
				 when Right(Class,2)=60 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=61 and Right(SubDept,2) <> 06  then Right(ClassLabel,12)
				 when Right(Class,2)=62 and Right(SubDept,2) <> 06  then Right(ClassLabel,9)
				 when Right(Class,2)=63 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=64 and Right(SubDept,2) <> 06  then Right(ClassLabel,10)	
				 when Class='3-4-08-15-65' then Right(ClassLabel,9)
				 when Right(Class,2)=65 and Right(SubDept,2) <> 06  and Class <> '3-4-08-15-65' then Right(ClassLabel,5)
				 when Right(Class,2)=66 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=67 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=68 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=69 and Right(SubDept,2) <> 06  then Right(ClassLabel,7)
				 when Right(Class,2)=80 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=81 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=82 and Right(SubDept,2) <> 06  then Right(ClassLabel,5)
				 when Right(Class,2)=83 and Right(SubDept,2) <> 06  then Right(ClassLabel,10)
				 when Right(Class,2)=84 and Right(SubDept,2) <> 06  then Right(ClassLabel,9)
				 when Right(Class,2)=85 and Right(SubDept,2) <> 06  then Right(ClassLabel,10)
				 when Right(Class,2)=86 and Right(SubDept,2) <> 06  then Right(ClassLabel,6)
				 when Right(Class,2)=99 and Right(SubDept,2)<>12 and Right(SubDept,2) <> 06  then Right(ClassLabel,4)
				 when Right(Class,2)=99 and Right(SubDept,2)=12 then Substring(ClassLabel,6,4)
				 when Right(Class,2)=22 then Right(ClassLabel,7)
				 else ClassLabel
				 End as Class,
				 Class as ClassOrigin,
				 ClassLabel as ClassLabelOrigin,
				 Case when Division=1 and Right(Class,2) = 01 then Right(ClassLabel,7)
		         when Division=1 and Right(Class,2) = 02 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 03 then Right(ClassLabel,6)
			     when Division=1 and Right(Class,2) = 04 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 05 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 06 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 07 then Right(ClassLabel,6)
			     when Division=1 and Right(Class,2) = 08 then Right(ClassLabel,6)
			     when Division=1 and Right(Class,2) = 09 then Right(ClassLabel,9)
			     when Division=1 and Right(Class,2) = 10 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 11 then Right(ClassLabel,6)
			     when Division=1 and Right(Class,2) = 12 then Right(ClassLabel,7)
			     when Division=1 and Right(Class,2) = 13 then Right(ClassLabel,4)
			     when Division=1 and Right(Class,2) = 15 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 16 then Right(ClassLabel,6)
			     when Division=1 and Right(Class,2) = 17 then Right(ClassLabel,7)
			     when Division=1 and Right(Class,2) = 18 then Right(ClassLabel,5)
			     when Division=1 and Right(Class,2) = 19 then Right(ClassLabel,4)
			     when Division=1 and Right(Class,2) = 99 then Right(ClassLabel,4)
			     when Division=4 then Left(ClassLabel,6)
		         else ClassLabel End as ClassLabelUpdate,
				 hierarchy_group_id,
				 style_id,
				 style_code,
				 long_desc,
				 Color,
				 ExtendedColorDesc,
				 color_code,
				  season_id,
				  Report_Date=convert(date, DateAdd(d, -  datepart(dw, getdate()), getdate())),  
				  Create_Date,
				  case when replenishable_flag=1 then 'Y' else 'N' end as replenishable_flag,
				  compare_at_retail,
				  case when active_flag=1 then 'Y' else 'N' end as active_flag,
				  style_status,
				 style_status_descr,
				 color_long_description as color_long_desc,
				 ReleaseDate,
				 season_code
from (
select distinct 
div.hierarchy_group_code as Division, div.hierarchy_group_label as DivisionLabel, 
dept.hierarchy_group_code as DeptCode, dept.hierarchy_group_label as DeptLabel,
brand.hierarchy_group_code as Brand, brand.hierarchy_group_label as BrandLabel,
subd.hierarchy_group_code as SubDept, subd.hierarchy_group_label as SubDeptLabel, 
hg.hierarchy_group_id,hg.hierarchy_group_code as Class, hg.hierarchy_group_label as ClassLabel,
s.style_id,s.style_code, s.long_desc,s.replenishable_flag,sc.short_desc as Color,c.color_code, c.color_short_description,
c.color_long_description,sc.[extended_desc] as ExtendedColorDesc,
s.season_id, convert(date,s.create_date) as Create_Date, sr.compare_at_retail, s.active_flag,
s.style_status,ss.style_status_descr,s.[eom_available_to_sell_datetime] as ReleaseDate, sea.season_code
from [me_wsl_01].[dbo].style s
inner join [me_wsl_01].[dbo].style_color sc on s.style_id =sc.style_id
inner join [me_wsl_01].[dbo].color c with (nolock) on sc.color_id=c.color_id
inner join [me_wsl_01].[dbo].style_group sg on sg.style_id = s.style_id
inner join [me_wsl_01].[dbo].style_retail sr on s.style_id=sr.style_id
inner join [me_wsl_01].[dbo].hierarchy_group hg on hg.hierarchy_group_id = sg.hierarchy_group_id
inner join [me_wsl_01].[dbo].hierarchy_group subd on subd.hierarchy_group_id = hg.parent_group_id and subd.hierarchy_level_id = 10000005
inner join [me_wsl_01].[dbo].hierarchy_group brand on brand.hierarchy_group_id = subd.parent_group_id and brand.hierarchy_level_id = 10000004
INNER JOIN [me_wsl_01].[dbo].hierarchy_group dept on dept.hierarchy_group_id = brand.parent_group_id and dept.hierarchy_level_id = 10000003
INNER join [me_wsl_01].[dbo].hierarchy_group div on div.hierarchy_group_id = dept.parent_group_id and div.hierarchy_level_id = 10000002
INNER JOIN [me_wsl_01].[dbo].style_status ss with (nolock) on s.style_status=ss.style_status_code
INNER JOIN [me_wsl_01].dbo.season sea with (nolock) on s.season_id=sea.season_id
where sc.reorder_flag=1 
)a
) AS pull_style;
