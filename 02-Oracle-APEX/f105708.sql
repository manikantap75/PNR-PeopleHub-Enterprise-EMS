prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>19393683361509567048
,p_default_application_id=>105708
,p_default_id_offset=>0
,p_default_owner=>'WKSP_EMPLOYEEMANAGEMENT01'
);
end;
/
 
prompt APPLICATION 105708 - PNR PeopleHub
--
-- Application Export:
--   Application:     105708
--   Name:            PNR PeopleHub
--   Date and Time:   18:00 Tuesday December 1, 2026
--   Exported By:     PAGADALAMANIKANTA35@GMAIL.COM
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     29
--       Items:                   76
--       Validations:              7
--       Processes:               28
--       Regions:                 70
--       Buttons:                 44
--       Dynamic Actions:         11
--     Shared Components:
--       Logic:
--         App Settings:           1
--         Build Options:          3
--       Navigation:
--         Lists:                  5
--         Breadcrumbs:            1
--           Entries:             10
--       Security:
--         Authentication:         1
--         Authorization:          3
--         ACL Roles:              3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                  10
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_EMPLOYEEMANAGEMENT01')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'PNR PeopleHub')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'PNR-PEOPLEHUB')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'D4F30BF2CAF9C633DF2F66437CC185AEBE411EF70102D579E87AAE4604250F3D'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(19418602674665545973)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'PNR PeopleHub'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_security_scheme=>wwv_flow_imp.id(19418608951612545988)
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'PNR PeopleHub'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201175139Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461376145626
,p_version_scn=>'15864643157367'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(19418603555887545975)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(19418604344499545980)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418598280342545965)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418598527140545966)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418598878692545966)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418599120099545967)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418599443738545967)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418599717441545968)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418600094618545968)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418600324910545968)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418600686000545969)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418600908533545969)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418601262231545970)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418601592450545970)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418601838026545971)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(19418602176107545971)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/access_control
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(19419453116840550961)
,p_name=>'Access Control'
,p_static_id=>'access-control'
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_version_scn=>'SH256:2nBPsvmvFJg5f1d7LwnGEEpfhgWMDPEN1q_L4jF6D6g'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419454125953550962)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Access Control'
,p_static_id=>'access-control'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-key'
,p_list_text_01=>'Change access control settings and disable access control'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419453617723550962)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Users'
,p_static_id=>'users'
,p_list_item_link_target=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-users'
,p_list_text_01=>'Set level of access for authenticated users of this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/activity_reports
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(19419449768713550956)
,p_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_version_scn=>'SH256:0_w0UN-ALvh1JCSIuah26RJZ4Z7bN-tVcaF3pLTdcAs'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419451367922550958)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:10012::'
,p_list_item_icon=>'fa-exclamation'
,p_list_text_01=>'Report of errors logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419452895034550960)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Automations Log'
,p_static_id=>'automations-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10015:&APP_SESSION.::&DEBUG.:RR,10015::'
,p_list_item_icon=>'fa-gears'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from apex_appl_automations a, apex_automation_log l',
'where a.automation_id = l.automation_id',
'and l.application_id = :APP_ID'))
,p_list_text_01=>'Report of automation executions and messages logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419450272531550957)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'View application activity metrics'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419451858771550959)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Performance'
,p_static_id=>'page-performance'
,p_list_item_link_target=>'f?p=&APP_ID.:10013:&APP_SESSION.::&DEBUG.:10013::'
,p_list_item_icon=>'fa-file-chart'
,p_list_text_01=>'Report of activity and performance by application page'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419452381132550960)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Page Views'
,p_static_id=>'page-views'
,p_list_item_link_target=>'f?p=&APP_ID.:10014:&APP_SESSION.::&DEBUG.:RR,10014::'
,p_list_item_icon=>'fa-file-search'
,p_list_text_01=>'Report of each page view by user including date of access and elapsed time'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419450739585550958)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Top Users'
,p_static_id=>'top-users'
,p_list_item_link_target=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:10011::'
,p_list_item_icon=>'fa-user-chart'
,p_list_text_01=>'Report of page views aggregated by user'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(19418604344499545980)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419446888072550949)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419447450663550950)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(19419446888072550949)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419447917308550951)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(19419446888072550949)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(19418603555887545975)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:9xI6UYh3PDbJYodwl-IhHPxWGrVTeDe5EXDc_OQUo4A'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419448594934550953)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(19418608802516545988)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419017743420549981)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Approvals'
,p_static_id=>'approvals'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418906703426547475)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Attendance'
,p_static_id=>'attendance'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419025948176550242)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145709Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418879605791546630)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Departments'
,p_static_id=>'departments'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418627899459546046)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Employees'
,p_static_id=>'employees'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418626330910546042)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418921273577547535)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Leave Requests'
,p_static_id=>'leave-requests'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418980679950549184)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Payroll'
,p_static_id=>'payroll'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19418954628620548397)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Projects'
,p_static_id=>'projects'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(19419326875881550599)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:06j9n7ebYTSTHkUI8kmTyp76TtsJfs1Ncn3xvOH0_ts'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419330312378550604)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Approvals'
,p_static_id=>'approvals'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419328359511550602)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Attendance'
,p_static_id=>'attendance'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419330838079550605)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419327895722550601)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Departments'
,p_static_id=>'departments'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419327360589550600)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Employees'
,p_static_id=>'employees'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419328808469550602)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Leave Requests'
,p_static_id=>'leave-requests'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419329802362550603)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Payroll'
,p_static_id=>'payroll'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19419329395769550603)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Projects'
,p_static_id=>'projects'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000CBA494441547801EC9DDF8F546719C7DFD9052C251B2CD03562DA186DA8D5182FAA696AB216BC34D51A28C1967F60136FBCF11AB8F6C61B93BD3331A14A105295';
wwv_flow_imp.g_varchar2_table(2) := '54BD91126A48AB35310659B06D14CC1269596C1A4ABBC3CEF67CCECC337B667666CE8FF77DCFD9F79C67C2B3EFF9F1FEFC3E9F79CE7B7E0D53463FAA8085020A9085785AD418054829B0524001B2924F0B2B40CA8095020A90957C5A58015206AC14280C';
wwv_flow_imp.g_varchar2_table(3) := '9055AB5AB8360A2840B5716535035180AAD1BD36AD2A40B5716535035180AAD1BD36AD2A40B5716535035180AAD1BD36AD960F508A74477E78765FD28ECE9F7DB6E996D42345BED277570ED00FE64FEF7F71FEF4F117E6CF9E7F71FECCDAF4EADAD5A4AD';
wwv_flow_imp.g_varchar2_table(4) := '99B5DF35DD927AA0117A6168573A31430D560210031760A6CCD47963A68EB5CCDAFEA1BEE9EA5805A68EA119DA25811A9BDDE38E5201127018B802E3D2AB5DA004269735A7D5550A40845B06A7E0A4B9C3C5FEA963688DE62E6A4BABC33B40DD81F00D49';
wwv_flow_imp.g_varchar2_table(5) := 'EB8AEE77AB00209D3EEEB6CE8DB57903480E571CAB3736AB5BCA5160EA18734D7CE1AB3D2F00D161F7872B5F12D4BB5EE69AF8029FF818A97380E8281DF6D159ADB3B802F804DF14AF617449E700B5CC74748A69F4B309156879F08D5380983013328D7E';
wwv_flow_imp.g_varchar2_table(6) := '36A502F8061FB9EC9C3380BA1DD3B32D97CEF15397DBB3336700E9D9961F77FBA9D5DD17DD0940DDE8E367A85AAB1F055C4DA89D00B4C9A38F1F0F045E6BCBD184DA1A208D3E26C80F136A1751C81AA020D5D34EC70AB41C44210700B99B9019FD94AA00';
wwv_flow_imp.g_varchar2_table(7) := '51C8B6412B805C8440DB0168793B056C7D68055054581F02B3F35FE5A56D7D1895AF7C0CDA810A155833D3CFD8346F0950BDE73F36C28652D6761E541820DE14084524EDE764056C7C5918A0C95DD2BD4D5140016A8AA73D8DB330405B56CD3E4F7DD26A';
wwv_flow_imp.g_varchar2_table(8) := '0352A03040018D51BB9AA2804D30508052C4D5DD9315508026EB536C6F834A2940153BBBDDBE673E787FC9DCBBBB5C714F8A35AF0015D3CDBA9480F3C1FF974C7BE59EB9F7E19D1824EB8A4BAEA0D600F59D147DC3F9962FBFFBB6C158C6AAF8D6B77B11';
wwv_flow_imp.g_varchar2_table(9) := '47C0999DDD6D9E997BD2900212FD2A9901ABE66A09104E588E601127E1186CEF6777C762B18CF1AD8FF34580F986A93D069CB9A7BF66F6ECDA691EDEFD50DCB72D5B1E88D350FED40A2020588EC0010E1C003087BE3F677EFCA3E7633B7AE4409CCAFA37';
wwv_flow_imp.g_varchar2_table(10) := '9E7CDC60E40726CA53CE8709CC441A228E80236D5DBEF256BCB87DC7AE380DE54F6D006A47DF70204078C0011280F9C2E73FC3A691B67FEEAB0603228CF2CB1180BE40029E6170E8D8E2B5EB2466FB83DD2814AF04F2A736006DDDBADD8803966EDE36AF';
wwv_flow_imp.g_varchar2_table(11) := '5EFC476C59FC00441810911F907C4144FDC3B61E7DC28A3E8CA336003118C2FFAE87BF1883F49737AF1A0C90D897C586216A47512D4B399B3C21471FC65D2B8018100648128D80E8273FFD75AE682491E8A3E8D49AFA7C5AC8D1075D6A09100303228946';
wwv_flow_imp.g_varchar2_table(12) := 'ACE7014922513CB9767881EFD6ADDBE6E2A5BF0F187D13D8590ECD6A0B90386214481CD6DEF9F7FF24CBC81488B66EDB6E980FD91ECAB8AC208D0051D268833ECAFED0D2DA03240EC149339FDEDB9F1F9D79F9A24983E87BDFF9BAB1FD000F910C508888';
wwv_flow_imp.g_varchar2_table(13) := 'C336B373AF6D1395966F0C40A81C9FA945D759E49071FDC62D368F35B90450742E9484277450C6891424401C52B0718372B99D6B4A4490BCED950C8FCB21E7AA2B488088085CD9E55A0D966BC45166E635516298E7904EB2CFEDDD3369F7C87D4D8187C1';
wwv_flow_imp.g_varchar2_table(14) := '0709101181CE03426C39CE9404383955A71E8CF910936B9693F6E823B3F1EAFDE88E79BC90F2A749F020459000D1710E2D0201102D67B805013CE4A5FC70F46152CDA93E10011379F25AD3E0419F6001A2F340C03DAFBC20497EEA10E3A62BDB81286D72';
wwv_flow_imp.g_varchar2_table(15) := '2D65926913E161FC4102C42931F7BB1800360A24A24D3B712B8275A20F90909F7218D186A8C31917DB0189947D59ADA9F0A04F9000D1710CE7938AE1780000126091893620B14E3EF2908A5D7AFD9FF13DB393A7CEC7D7850049F625D3FBF73F4AAEF697';
wwv_flow_imp.g_varchar2_table(16) := '9B0C0F220409D0A487AE000048808801020E20B12CDB58163B7AE440FC4C10110D9864BBA4D427CBC3691DE0191E53DEF530018A6E3130D0510E673B0644323F021C2213DBD827C6A18B65B6B3FFE9A7BECCEA0663C2CE991F914C762A3C5D258204882B';
wwv_flow_imp.g_varchar2_table(17) := 'CA320F1A3E8C7587B5FE1738B0E148423926CC72A79EFDD87AC9F525B916C4F527B62A3CA8D0B52001A2EB0FF49EDE9B1485C837CE8085C8C47E40221D6700285148E119542958809251480E4583434B5F030C0E731CBED272CBE18D431979EB7A6F8BB1';
wwv_flow_imp.g_varchar2_table(18) := 'E5B160016290128588201C92D856C4884669E5C893048DCB0269659AB03F6880884272679D2BC957AEBCE3D567498838BB53888C091A2068E1391F81E8DC1FFF96F9D155CA163185A8A75A2F091E20C6918488C3999C59B1CF872944EBAAD60220860344';
wwv_flow_imp.g_varchar2_table(19) := '3CED27D1280912936CE64818795D9842D455B136007587630C20CDF41E5D35D1079030E64818D1490CB0B0285BA17F0A510DE640A33C1F4FAE77EC3244A4991E4C12994CF4E10DD12889EF810117401505A9E910D52E020146D20426B9190A3CBC5E7CE8';
wwv_flow_imp.g_varchar2_table(20) := 'B96F9BAF3CF1586CE40724850825F259ED01420EB97A2CF0B00DFBD2BE470DC68F1DB00E4444A32273A5A646A2DA03340E1E8011E3E7552422B18DB992428412E9961FA0F43A374D8E2CF0243B4B34E2B0C636850815D2ADB600658187D78CE5C70D442A';
wwv_flow_imp.g_varchar2_table(21) := '854894C896D612A0ACF0F08AF1289914A251AA8CDE563B80F2C0C3A41A584649F3EEED3BFDCD7A38EB4BB161A15600E58587D3F90D8A441B38B4119D78684DAE1F2944913023FED506201FF0F0CC0F57B615A211E4F436D502205FF0F4348A6F8F2844A2';
wwv_flow_imp.g_varchar2_table(22) := 'C6605A2240830DBB5AF30D8FF4532391283198060D5059F088640A9128B19E060B50D9F088643E204ABE2E24ED84920609108F92F2703BA7E169675259F270B6C58439ABD35C43C48B8FA142141C40C0C3F3C859C0C892272F3C02992B88E4D522A937B4';
wwv_flow_imp.g_varchar2_table(23) := '343C807A3FBD5B45E419766E1E882EBC76D9FCFC17AF9857FEF067B3B2F271BF2AF9FD217969B1BF239085A00022FAA0ABDCF06439697201D067E449B6C7725688DEF8EB15F3DEF287E6F2E24DF3D6DBFFA5686C3C06C2028764D2D02C0480FA9ACA4361';
wwv_flow_imp.g_varchar2_table(24) := '7BF6ECEC6F93056E8A72F5B84C78A4ED2C10CDCEAEF7F9F69D15291AA7BCF51A2F04F8272880445F9EDF916549818A07C3D20E6D45E73CD2CEB8340DA2179EFF56FC2B20CF3DFB9499FBE61303D5F0CB20F46B6063202B4102F4DEF2FB1BE4052A6CC38E';
wwv_flow_imp.g_varchar2_table(25) := '68831CDA70529EB3ADA868AE7F9320DAB6ED53F18F7AEE7BEC91813AE531DA493F5933506093AD04059088BCF2F1DDCC3296058F74681244924752E0E1315AD629471A9A850550EF7781AEFEEB86595D1D9C478C12BE6C78A40FC090BC770628B28F94C7';
wwv_flow_imp.g_varchar2_table(26) := '654F9E3A1FBF15C2BAE46539340B0AA0F80D8B071F32CB77EE9AC56BFF190B117055058F0090848828C3C3FA623C1A22F39E195E3BDA11DEFF13667A9FA000A2CF3886B9CCE2B51BE6E573AF45205D37ED95EE218DB9D1D2CDA5783B6764E4F339E7A13F';
wwv_flow_imp.g_varchar2_table(27) := '938CBEF26E1A1186BE485E96672270E81B5F0A13F0273880D01AE1710ACBFC7F5BBFFDFDEBE6CC6FFE642E5C7CD35C7A6391CD86FDE48B572AFE0348F405983096430747240D12203A8F537006A0F08D169BE19B1D19FB8D7EBC2B102C40A20CA0F08D16';
wwv_flow_imp.g_varchar2_table(28) := 'E39B8DC97E4DFD2A103C407EE5D1DAD3145080D214D2FD1315280CD0FD69736D62CDBAB3110A1406A811EA34649036C140011A05896ECBAC800294592ACD384A81C2009DFAD9419D038D5234C06D36BE2C0C103AAD99D6ABA46A212BD03961D37B2B805A';
wwv_flow_imp.g_varchar2_table(29) := '66F5824DE35A367C05AC00EA18A311C884FDB1F5A11540BF5A38AC0085CD8FB1F5A1154068A7F32054100B2DB59BFF305A0700AD5A4DC2E8845AB80A58034408D4281426002F2D1C3E6EDB736B80E8C09AD128840E6199FDE18BF13A01882844656AE128';
wwv_flow_imp.g_varchar2_table(30) := 'E022FA305A27005191316E88EED6A57FFD2AE0CE57CE00EA12EDAE637E056C72ED9D135D5FB9D1C0194074878EE9841A25725B2905F00D3E72D9985380E8984EA85161739A0FDF3807880975C7740E6C4E099BDB2B7C826F5C2BE01C203A4847E9302193';
wwv_flow_imp.g_varchar2_table(31) := '75B5EA14C007F8029FF8E8851780E8281DFEE5C2C12812754EB0AE5685029D13F8005FF86ADD1B40D2E1EEA44D21123DCA4B3B4ECFB6C6F5DB3B40340C442F2D1C6AE9B522D4F06772B8426B34F7D7D27ACDA50024CD312806D70549A392E862935256C0';
wwv_flow_imp.g_varchar2_table(32) := 'F17DB8A2AD612B152069BC0BD2E1E3C0D489CFD88009931C9A4E520060F812A21D1A56018EF4AF1280A47152267849A056A75B8F8BB54CEBBB4D37D142520106CDD00E0DABB4CA011A1E3C6F08889D5C3878AEE9265A483AAC57D5EB9B0EA0AA05D1F6F3';
wwv_flow_imp.g_varchar2_table(33) := '29A000E5D34B730F29A0000D09A2ABF9145080F2E9559FDC8E46A2003912B2A9D528404DF5BCA3712B408E846C6A350A50533DEF68DC0A9023219B5A8D02D454CF3B1AB702E448C8E6543338520568500F5DCBA98002945330CD3EA8C027000000FFFFA8';
wwv_flow_imp.g_varchar2_table(34) := 'BB401100000006494441540300717B5B99EDD984590000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(19418605889220545983)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC9DEFAF1D4519C787D2420B9E146EA16A0DC458C4221A5E54A24D6C405FF94E2326261A135FFA4E5FE85FE11B5EF91FF8C2C446F0477C0762';
wwv_flow_imp.g_varchar2_table(2) := '4910050C482D1404C55842291709B625DC12DDCFB9F739CE9DBB7BCE9E3DB37B7766BE27F7B933BB3B3B3BF37D9ECFCECC9E73CFDDF3ADEF9DFAAF4C1A941A037B9C5E52A060050440C1CE57D79D13008A82A215100045BB5F9D2F1800395F0A680AA418';
wwv_flow_imp.g_varchar2_table(3) := '285C018D00850740E9DD1700A54740E1FD1700850740E9DD1700254680FA3C534000CCA450A644050440895E579F670A08809914CA94A8800028D1EBEAF34C010130934299121408FB28004245B45D940202A02877ABB3A10202205444DB452920008A72';
wwv_flow_imp.g_varchar2_table(4) := 'B73A1B2A20004245B45D9402050150945FD5D9960A08809642A9589E0A08803CFDAA5EB5544000B4144AC5F2544000E4E957F5AAA50202A0A550491753E31B1510008DD2E840090A088012BCAC3E362A20001AA5D181121410002578597D6C544000344A';
wwv_flow_imp.g_varchar2_table(5) := 'A3033928B0A80F026091423A9EB50202206BF7AA738B1410008B14D2F1AC15100059BB579D5BA4800058A4908E67AD40C60064ED37752E920202209290AA264D0504409A7E53AB232920002209A96AD2544000A4E937B53A920202209290A3AA468D69AD';
wwv_flow_imp.g_varchar2_table(6) := '8000682D950AE6A88000C8D1ABEA536B0504406BA95430470504408E5E559F5A2B20005A4BA5822928B06C1B05C0B28A15587E63E38A7BF79DF36EFDCDBFB92B97D6B352400064E5CEB89DD9D80AFC77FF7DDE6DBC7F655AF995CB6F6705810098BA55BF';
wwv_flow_imp.g_varchar2_table(7) := '7C05EA02DF3F9E130402C0F7EC569E00C018EE19FACDD6AB2980E53966B651DD29B74E4D3AA11FD3FE79777CEBD0E1C387DCDD77DD619B2E170804C0964B67CEAFE6BA0CF9184E66E837A3A8E5396646D9F50A0E80A04C6AB651013C2FF0EF3B79DC9D3C';
wwv_flow_imp.g_varchar2_table(8) := '718F3B76E7ED3B2048ADAF617B330220EC5ABBEDD0F90478BB3377960288F50A0482290518365A06FE2D6B077776B6DA73E0869BABDF69FF140BC03CE7E3D2231F3DE4EE3DFE29F7C0D74ECEEC473FF886C36C1FC731CAFB0644C000045CC73F36963C6D';
wwv_flow_imp.g_varchar2_table(9) := '63E4A2AD7E9B98EAD81DBF2EF0CF9C7D7956FCC08D6BB37CAA99220168723E414F7013E4DFFEE697DCFD273FEB3EF1F10FCFCC9C6CFB388E519EF34218808020E37A76EE5852DAE6B76551E053F68573AF914C2D87BB3F1D290E00823174BE053E414F70';
wwv_flow_imp.g_varchar2_table(10) := '23CCB2C67906431D08EBD5D468A39A722C5BEF10E5E7DDF1FDEBE776F7A76FC501B0F7BA03F47B9B7DECC82DDBB657DD680281D1608C10D44D75420D72BCFBD3C7E200D8B7EF800B87EF3F3DFDA23BF5D069F7BBD37F4193680608E168D00B04D15ADC5C';
wwv_flow_imp.g_varchar2_table(11) := '518E777F7A5B1C00749AC5DBDAAD476B41F8F1833F8F0A0210B03EE0BA66A94190EBDD1F7F1409001DC7860281F5010B65D61A5C170302D2142CD7BB3FDA170D00026080104E8BD8CFD428E6B4E8C4E73F4DB533E3FD82D9C6483339DFFD915C00A04265';
wwv_flow_imp.g_varchar2_table(12) := '40D0F7B48891C05F13F00C7E8C8BE24A8ED94FCE777F3A290050C1B3BE41604DE043F0DEE5B7BDABEF4EF6D4C38FB826B316D58D90766C37D355AF2D001A140484C94D476A17CA3FFDD9A32B2D9481C0D6038C02BC37E1067C75B91E7A0CD8C4C12E2500';
wwv_flow_imp.g_varchar2_table(13) := 'E6483D7D645ABDDD1FDEFDCEBFFE965B757DE0AF07C237E6E63469E54304FFB2D70BFBBF72234654810068E10CEE7E4DEB0346831655EC28C27AC046010E0EB11608839FC0A65F8B8CFED3C61C4D002CE1550281602170EC344683AE4F8AFC51A0EFB540';
wwv_flow_imp.g_varchar2_table(14) := '5DF0D31FEB47A9A900E8E07902C787E05FE72F76A8C54D3F646727B216B07CEC54C1DFAC68C20034776A8823759F29EA72DDBEA7410AFEF95EC90A00E6D1BCB984D3E7777BF5A357B7FE489C9A56F9305D9FD32074F017BC8C5A8C5EB459B6A940560010';
wwv_flow_imp.g_varchar2_table(15) := '944C2570FAFA9BFD7D85471858D7EFBF6153CD11FD0EDBA8E0AF774E5E005C7D6F5B2FFB02E1AA771DDED43A71EFD16DD75D6683A741561E782DBF4AAAE06FAF5E560034751B10088AA6E3CBECA71E3F507953ABEEFC57FEFEC6F4CDB2AE4F88EAEA6CB3';
wwv_flow_imp.g_varchar2_table(16) := '8FF6D15F2BAB3BBF29519F660B007766BFCB04458C6911F558BDE1356C3FE9134FFE75FA66599B37CC965E0873811A53F0D788B2605756008477663E821C062901DC150402CCD7B3E9EEEF97210F04B1FFCE807A7DA36DF4CDF6E9CE6F4ACC4FB302A0AE';
wwv_flow_imp.g_varchar2_table(17) := 'AB04297F905207C2B24F8CFC000BEB0BAFCDDF17876500212C17635BC1DF5DC5AC00D8E7FDBD2F737093858526208401C9884150134056B629F5CB500FF53595B5FD94A1AC4D71C8DBB15829EDA20F569FEEFCA644BB342B0016759980EC322D0A83ECF6';
wwv_flow_imp.g_varchar2_table(18) := 'DB0E375E2A5CF4724D4603AE4BBEF1C40E07C27629F89717312B00F6EEDDDF4A010291800CEFC8DC49EBD607ECB78A398711C5B6FD94E0679AD3F77C9F6B961AFCF43DA6E505803705E229CC22A1008180C6FCB204FC34C02EAD4FBF17DF3FC639FEB69F';
wwv_flow_imp.g_varchar2_table(19) := 'F73F13D42708D3B6797F48A33BBFEF85E5F25901B05CD7374B13D0582D045590B14ED82CE9A65F9568F9BA94A94E580F20D495F5F7F91FA558F4A95005BFAFDCEAF9AC00E00F584C123EA6FCFA1BFFB1CD852910D44D8BEC44029B32B6DD945286B276DC';
wwv_flow_imp.g_varchar2_table(20) := 'CFDBBE309DB7A6F0CB2AF87D35E2E4B3020049FC27412F9E7B955D4B19016C20F0F48600E6312AFB9B2AF29F385186B2D4819167DF3CF3D7148C381B355FA1A8E09FA760F763D901B0DFFBCAEE36D38F26E9085CA634A47E8086E559F89E7AE8B45B75E1';
wwv_flow_imp.g_varchar2_table(21) := '0B6C5677380D52F09B32F1D3840068D779A641FE2810DE9DDBD5D2BE54DDC2B7CB35FD8F45330A10F4B482944539794C0B5E548867D9018034FE28D0E66910E77435029769927F3E2382BFDD26CF28E38F0204FDF49DEA6A216EE72BF84D897869960030';
wwv_flow_imp.g_varchar2_table(22) := '0A98442C8699A6D876EC94C0659AE443E007F232D763CAE59FCB4860E72BF84D89B869960020D1E4A623CE5EAC05BA4C4BECFC362910B0E865C14C20B739A7AE0C234AB85FC11F2A126F3B5B001805081C938A69C9E5CB976CB3B794116195CA391F88FC';
wwv_flow_imp.g_varchar2_table(23) := '3A980ED53D19F2CB28DF4D816C01400EFEFED55F10FFE2577F64F7E86D0704558BF9366941500911F9276B00D0CA5F10B31E78F027BF717D4F87B8EEAA26085655B0DDF9D903104E855858321D1204ED0224F752D9038003990AF9EB01F601419F4F87B8';
wwv_flow_imp.g_varchar2_table(24) := '460CD3481043C5E63A8A0080EE03C1C47B32E4AA174F87567D07B7AAA6F71F41D09FC4C50080844C87261504E16800088C06981BE9AB5408FA76475100202610301AD441000836228C1106418007E35A7100987C40107ED3B31D03040C18309E1CF135E8';
wwv_flow_imp.g_varchar2_table(25) := '186098EDC6425A109897E2A4C50260F2F920F8EF19D871529E1CF10815030C3316D20062600C058420C02B71AC78004C4640981C3CE2265B6B8426185CCDCBC0302018216A8A45DD2508E2C82900021D6D8D000C4C91B049054508C4E1C3875CD38B1102';
wwv_flow_imp.g_varchar2_table(26) := '08B0A63231F60B82D5551C3100AB772E560DF6ADD356DFDD77DDE14E9EB8C73DF0D52F4F8D6DCC8E93020126085063BC260016F826FC831402FDD89DB76F3B8B6D0C2038EE1F0402D608FEBED8798D04DD15150073B46B13FCE1E97520B04660B1DCE722';
wwv_flow_imp.g_varchar2_table(27) := '5910849E68B72D001A74EA12FC7E5580108E062C920581AFD2EEE705408D0F560D7EAB52109812E34D0540E09B58C16FD502C17D278FDBE6345D38124C4B75FFA5E9507BED0480A755ECE0B7AA6F593BE80481A931AE54006CF96395E07FE1DC6BEED4C3';
wwv_flow_imp.g_varchar2_table(28) := '8F38D2ADEA762482608724A3D821002A37AC1AFC67CEBE5CD5E29CA5D38D9A5F82A046945DDE553C00B1821F3F864F7DD8179A200815D9DDEDA201881DFC2C78DBB8F3E2C5777614D3C2785392A17F170BC06E053FEB84A6A99220183AFC9D2B1280B104';
wwv_flow_imp.g_varchar2_table(29) := '3F7F9433B9E9FF5FE0E5AA9720A84418F0A73800C614FC7C049B4F9F4E0481DBAD5751008C2DF8CDE982C094183E2D0680B106BFB95C109812C3A62302A0BF8E8F3DF8ADE782C094182ECD1E805482DF5C2E084C8961D2AC01482DF8CDE582C094E83FCD';
wwv_flow_imp.g_varchar2_table(30) := '16805483DF5C2E084C897ED32C01483DF8CDE5638120FCA77DD6BE1CD2EC004832F8E744D21820E07B91F87F65739A99ECA1AC00C82DF82DAAC602418EFFA0231B00720DFEDD86C0FFE77F394E85F201C0FB77A27C2CB9ED2733C30FA7AD722E9FEDE1E3';
wwv_flow_imp.g_varchar2_table(31) := '0D16B4B1D3DD1809F8E77FD60FA642B98D025900C0DDDF9CC437B6E518FCD6BF98103CFAD8B38EAF6BC11EFDFD7376891DA9FFAF5B731B05F200C0BBFB7FE1F81D3B1C58B723A53B7FD8FE181010F04FFDF9A559D54F3D73CEB16FB6C3CBD4FDEB56EFF0';
wwv_flow_imp.g_varchar2_table(32) := '4AD9DD3E397900FCBBFFB13B6F73FBAEBB71A1A62907BF756E55080878ABCB521F08DB977B9A3C0057AFBE37F3D1B5D75E3FCB376572087EEBDBAA10583D25A7C903E03BEF93473FE26FD6E6FDBFC61AF382B7B6F1353BBB42E03FDDB16AEBF6718CEF19';
wwv_flow_imp.g_varchar2_table(33) := '22CDD19207802713CB3886A0A73C69D7C572DF4F7B68DF32D605029EEEDCFBB963EE9A6BF6B85B0F7DC891BFFF8B9FA9BDACFF0DD77BF7EEAF2D93EACEE401585678829E6F71266D736E38651A5BF05B1F3A415005FC0FBFFF75F7DDEF7CC53505BFD59F';
wwv_flow_imp.g_varchar2_table(34) := '6BBA8B00C49134FCC715716ADDAC2595E0DF6CAD735D20B0739BD2B3675F717CC5BB1DEFF37D0EBBC690E99E212FD6F7B5DEB87031DA25520B7EEB786C089E79EE1F56B563F49B6D6492491E80FD37DC3C73C58B2FFD73965F25936AF05B9F6341C03FF6';
wwv_flow_imp.g_varchar2_table(35) := 'E07F1B58BDB9DDFDE957F200E06C3A82ADBF7DC95DB8F026D9CE967AF05BC7D16552F36D13FE82D635BCF81F063B82DFBBD1349C96E4EEE40140757F683EF3C22BEE830FDE67F7D2964BF05BC7EB20603ECF471F008140B7B2E431029FEF26DA76E7AF82';
wwv_flow_imp.g_varchar2_table(36) := '3FC7BB3F7DCF03801BD7E8CBD418059E3F73CE6DBC7F69BADDF6D7A0C1DFB65111CA01C1DAAD475DF8B00010087460C0C8637EE073796E2EB9063FFDCB02003A32F186FB975FBDE01EFFC3F3AD20B8B8FE8E3BFDC4B3DBBED93947A74F0E1E596A110B30';
wwv_flow_imp.g_varchar2_table(37) := '6B15383907BFAB5ED900C09D8EC0ADFA34FD6124F8E56F9F74CF3EF7FCF47BFB1911981A9959E03F76FAE96ADDF0D6F41C7E5147AE4EA75FD3A0664A5319414E9F31F2D8A4BA914CAD02C615F0CA06007C85830960F2668C067CFC01181EFAF5E3CE2C0C';
wwv_flow_imp.g_varchar2_table(38) := '7CCA732E7590CFD9E823C6A8001018798C1B099673FFFDBE6505001DC3B138946066BB8DD99D8F73DB9457997C14C80E00730DC16C200003416EC7C863136FB82FE9AEE776F135B64B670B80090D0818C33B4060E431821EB3B24ACB53207B00CA73A97A';
wwv_flow_imp.g_varchar2_table(39) := 'BC8C02026019B554363B050440762E5587965140002CA396CA66A7C0800064A79D3A94810202200327AA0BDD151000DDB5D399192820003270A2BAD05D0101D05D3B9D99810202600827EA1AA35540008CD6356AD8100A08802154D63546AB800018AD6B';
wwv_flow_imp.g_varchar2_table(40) := 'D4B02114100043A8AC6B8C560101305AD7E4D1B0B1F742008CDD436A5FAF0A08805EE555E5635740008CDD436A5FAF0A08805EE555E5635740008CDD436A5FAF0AF40840AFED56E552208A0202208A8CAA2455050440AA9E53BBA3282000A2C8A84A5255';
wwv_flow_imp.g_varchar2_table(41) := '4000A4EA39B53B8A0202208A8C4125DA4C460101908CABD4D03E1410007DA8AA3A9351400024E32A35B40F0504401FAAAACE64141000C9B82A8D86A6D64A01909AC7D4DEA80A0880A872AAB2D4141000A9794CED8DAA8000882AA72A4B4D0101909AC7D4';
wwv_flow_imp.g_varchar2_table(42) := 'DEA80A4404206ABB549914184401013088CCBAC85815100063F58CDA358802026010997591776BA2D80000004449444154B12A2000C6EA19B56B100504400C995547B20A0880645DA786C7504000C450517524AB800048D6756A780C0504400C155547B2';
wwv_flow_imp.g_varchar2_table(43) := '0A0880645D378E86A7DE8AFF010000FFFF1D3434FB000000064944415403001C7B68973746E3B00000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(19418606114012545984)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D4D8C1CC779866BD7144D4AD8905A8A94B98A045994E35841E083E0584A40E8073906B1638688A30039EB984BCE24CFBEE4A86380C0760C';
wwv_flow_imp.g_varchar2_table(2) := '598110044860C0A0681A20244507816048C9122153F00AA4A8A51987A4C495B8996786355BDBDBF3D3DDD555D55DEF801FABFFAABAEAF9EA7BBBBABA6776D1E8230222902D010940B6AE57C345C01809807A8108644C400290B1F3D5F4BC09D07A090014';
wwv_flow_imp.g_varchar2_table(3) := '64229029010940A68E57B3450002120028C84420530212804C1DAF66E74DC0B65E0260492815810C0948003274BA9A2C02968004C092502A021912900064E87435396F026EEB25002E0D2D8B406604240099395CCD1501978004C0A5A16511C88C800420';
wwv_flow_imp.g_varchar2_table(4) := '3387ABB9791328B65E025024A27511C8888004202367ABA922502420012812D1BA08644440029091B3D5D4BC0994B55E02504645DB4420130212804C1CAD668A401901094019156D13814C0848003271B49A99378149AD97004C22A3ED2290010109C004';
wwv_flow_imp.g_varchar2_table(5) := '277FFFC5979F2DB3175E7CF9B82C5D06653E63DB043767BF395B01A0536004F3DFBEF86F27ADBDF0E22B1BD8A2593C5966C62C1E93A5CBA0CC676CC3A7D6367D3D1232FA41AE4A908D00E0E44DC7BFB241A7C008E605B3F1ACB55C3B424EEDDEF4F548C8';
wwv_flow_imp.g_varchar2_table(6) := 'E8078803FD830B02D6271ED3DAD25B0120E071E4C8A9A380DF74FC3424DA972B01FA071704CC1504FA525F99F44E007016418FAAE3C89153FBEA3EB5AB4D02A3BEB3788CBE8420704169F37C31CAEE8500D8A0C749386BE4B8183875CE7E13583C461F43';
wwv_flow_imp.g_varchar2_table(7) := '08B03EB4B5D30260035F41DF87AED8A5368CE60E10012CE59ACFAA5B270540813FCBADDA1F86C0A61084399FFFB3744E00505C5DF1FD770495D884C0E6AD41935262E4ED8C00D8AB3E137B3140E99C22309B0042F0F2F1D9C7A5734427044057FD743A8C';
wwv_flow_imp.g_varchar2_table(8) := '6A328B0022C0CB64F18560564DD99FBC0010FCBAEAE32A59B7082004E98B40D202A0E0EF5697576D8B04D21781640540C15FEC4C5AEF2681B44520490150F077B3ABABD693088417814935296E4F4E0014FC451769BD1F04D21481A40440C1DF8FAEAE56';
wwv_flow_imp.g_varchar2_table(9) := '4C22909E082425009AED9FD471B4BD3F04168FF14E4B2AED4946004657FF54B0A81E22D01E8105F3A563A6C54F95A293108051F0F35E7595AAEB5811E82601BEAD3AEAF3F1EB9F840068E81FBF23A806A109A4712B105D005251C2D0EED7F9446021815B';
wwv_flow_imp.g_varchar2_table(10) := '81A802300A7E0DFD8D3E5912E056C0F7846055905105A06A6575BC08F48DC042E451403401D0D5DFE8230226F628209A00C8F722200223020B114701110540F7FE461F111810601430481AFFAB53401401180DFFEB54577944A09F04624D064611003DF7';
wwv_flow_imp.g_varchar2_table(11) := 'EF672756ABEA135888741B105C0062299DD147041226C06D408CD8082E0083133E9BB01F5435118846A0496CD4ADF4E09C75B3D6CBB761BEF44CBD9CCA2502FD26102336820B00439D7EBB51AD13817A0462C4465001D0EC7FBD8EA15CF910083D0F1054';
wwv_flow_imp.g_varchar2_table(12) := '00F271A35A2A02F5082CD4781A601A7C820A408C7B9C066C9455047A4F20A800C4B8C7E9BD07D5C05E11081D23C10420F4BD4DAF7A851A93158190B1124C000627D2F3FFACBAB11A1B8240D3730CE2B26911CA2F0222E093C02028835D2C07E7F259F5C9';
wwv_flow_imp.g_varchar2_table(13) := '65690270321BED11019740C8580926006E03B52C02229006816002107A76330DBCAA8508B447C047C9C104C04765558608E44020E4C5520290438F521B45600281200210F2B9E684766AB308748A40A8980922009D22AFCA8A400708F8AAA204C0174995';
wwv_flow_imp.g_varchar2_table(14) := '23021D242001E8A0D3546511F0454002E08BA4CA11810E12900074D069AA72DE047CB63E88000C4E12ECDD669F705456BA04D6D76FA55B390F350B153383F378A8AD8A108140046EDD58336B1FBF6F7EF7DB55C372A0D3F6F6341280DEBAB65F0D23D809';
wwv_flow_imp.g_varchar2_table(15) := 'FC5B37AF8D1BC6F2EFAEAF8ED7B5509D8004A03A33E50848A02CF0DDD3AFDFBE65721201B7ED3E9625003E287A2C637D706F4BA7C7E8D8D8DA60C88BB18CB1CF9AC753275514EDA3CD5CE58B153B70609FC1EC76898025513D95005467E63DC7FA20E809';
wwv_flow_imp.g_varchar2_table(16) := 'ECB541A00FEF6D07C35C3A3E1D1BB3276419639FB5619EC1309880B1C77539A51DB489F615DB41D03F73F84973F8E96F0E8D757B0C5CD6071CEDBAD2F9084800E6E3E4FD283AAB1BF474E0BA27212F01B3868074540CE60DFC0796F78C31EDDF77FF7899';
wwv_flow_imp.g_varchar2_table(17) := '857BEED94D22AB404002500196AF43097CAEF4046E59992B07F719EC5B4F7EDD6047BE7BD8602CBB569697321103CE4150951D93D2B6F5C1557B6D205CD4B9582FAEF0F68AEF06BE3DEEDCF9F7ECA2D97DEF563118EFE8D1421B4D9100B4417542990424';
wwv_flow_imp.g_varchar2_table(18) := '9D9D20750F21D83182FC1FFFE1AFCDDFFDCD73437BF6F01F1BECB1471F3418CBAE712C791005F2BB65720E828A73BADB535B46088B759A15F81C7FE1DD4B2463DB7DDFF278590BF3139000CCCFAAD191042201E91642D012C036E0097277FF3CCBE44114';
wwv_flow_imp.g_varchar2_table(19) := '280321C0DC7C9C13D1E1FCEEF61497E7097C5B6F5DFD2D8966A904A019BFB9737FFEF9A7DB8E7D68E581E1957DDB8E9A1B10020C11C0DC621082D445E01B5F7FD4940DF5DD76B0ACAB3F14FC9804C00FC799A5ECD8B16BDB316FBEF58E79EDF4D96DDB9B';
wwv_flow_imp.g_varchar2_table(20) := '6E4004B02E8AC03C6DCFF1EA3F0F973AC74800EA50AB91877BD4E5FD87B64D5621023FF8A79FB626047D13015DFD6B74BE2959240053E0B4B10B2160C6FA9E9D5B1F59B525048C04986760BEC1B6A70BB703B6AEC55457FF229166EB128066FC6AE54604';
wwv_flow_imp.g_varchar2_table(21) := '96F6AC6C1B0D50581B42C044219384946F0D11581F3C82B3EB5D4875F5F7EF2509807FA67397881094DD16500042E07B7E809100655BFBF4E6E6176BECB694D35CAFFE6DFA4402D026DD39CB9E24048880CFF9014602EE9CC0F05D811B6B73D6B2FDC3AE';
wwv_flow_imp.g_varchar2_table(22) := '5EBD6EAEAE959BAEFEEDF09700B4C3B556A90801F303C5CC3E85803901570452BA15E00A7FEAF45BA6CCD867B99431B2FB9456232001A8C6ABF5A3118169B7053FFCC9C9C64F0C1001B721B16E05785DD9ADC7BCCB309AF7581D379D8004603A9F687BE9';
wwv_flow_imp.g_varchar2_table(23) := 'E46542B0FAD127861141D3F9017714C0AD40E80941829FF356059CDBD5BF2A9FAAC74B00AA120B7C3C42B0B477FB13034480D180A9F989390A28063F8F4411BB790C1E359BAC6C25042400255052DBC4D75CE9F8C5AB1FA3818B1F5CAE5D5D771450BB90';
wwv_flow_imp.g_varchar2_table(24) := '8A19CB829F47A2158BD1E19E0848003C810C510C22C055922BA63DDF99D7FFC72E564EDD5100C3F1B66F0314FC955DD47A060940EB88FD9FA0EC7B0575CFE2BE21D8E664A082BFBA8742E4900078A0CC9533D637EDF84661932634CD3FCFB915FCF3508A';
wwv_flow_imp.g_varchar2_table(25) := '738C04A02177029F1FB5E0793A1D9DF586454ECD4EF99C6BEA4115763EF2F081F1D1DC068C573C2DC0C42D97DB17DDF37B82EBA11809404388EEF7FCE9E8042741DAB0D889D9DDF371907B1FCF7A55E3ED40370FA31977BDC9B282BF09BD307925002D70';
wwv_flow_imp.g_varchar2_table(26) := '4604D6F89D3BCFAFD9222C888CAD728C597C7BEE59A9827F16A1E9FB43ED9500B448DAB710509EAD2EC13FE9EACFA341BE4380CDF3C2903B1168CB6F922AF89BD00B9B5702E09137DFB623308B4512B85CBDB1E2BE79D78B7927053FE55DFAF00AC9D078';
wwv_flow_imp.g_varchar2_table(27) := '61685E2120C3E7B79BFDD14D053F14BB63128086BE7287E4144560F26BBD4521188AC0CD6BB5FFA025F9291F2B96CD36D7DC893DBB1D2138F3E6FB76B59554C1DF0AD6560B9500B4841721281B1110C855E707AA5CFD690E137B6522F4D9A737D9DD8A29';
wwv_flow_imp.g_varchar2_table(28) := 'F8FD610D599204A0216D1E6B4D2A82404408CAAED8F30A01C1CFB1F61C6565D97DC5D49E9B7B7CAC6C6450CC53675DC15F875A1A79240001FC4020965D913935C14D90AF4FF8792EF6731C46105316CB65C6841FE6EEE3787E0E0C4390DC7D3E9615FC3E';
wwv_flow_imp.g_varchar2_table(29) := '28C62B4302D090BDFB5AEEACF7F209C6322120C8872F13151E1B220C6EF5A6BDB547E0739F8FFDA0A55F1976EBC2B2821F0ADD36094043FFED28FCBAEF3CC521040CE531F7788460EDEEFB030417EB763FC792CFAECF4A11024461D671EC7785A5F8A211';
wwv_flow_imp.g_varchar2_table(30) := 'FBCB8CFAB913A0DC0AE90DBF3252D5B6853E5A02E0917895AFE712CC18815DAC0281EF0617FB39967492B1BF581622C03B0193F2946D2F9EB7EC18057F19956E6E930034F41BDFD56F5204815B765BE096590C6C779FBB4C591C8BD9EDEE3B01765B312D';
wwv_flow_imp.g_varchar2_table(31) := '4E0EAE4F988F209F821F0AFD310980075F32FCB5C5CC9A07B0C7155382D70A01937DD67894C8BEE2F193D63916231FC6F2A463EDF679270715FC96587F520980075FEEBAF7FE7129556E03C6999C050296197B6BD382937B7C26FC30969D62867F74745A';
wwv_flow_imp.g_varchar2_table(32) := '5EF75896111C528C094952D714FC2E8D769663942A01F0409DDB001FA380AA55F9CDEAD57116EEF7F98DC0A2108C0F98B1F0F4B79FD87204016F37B0ECCE0DD0564DF8593ADD4E25009EFCE77314306F95DCD97BF230FA4008AA4EFC9197D1823B0A20E0';
wwv_flow_imp.g_varchar2_table(33) := '990B50F043A7BF2601F0E45B46016E5175E702DC32662D73BB60E70D661D3BCFFE6DA380DFAE1A84C0E6D595DF92E84F2A01F0E84BF7577BB91AD71D8E57AD1242C0CC3F577052AEE655CBE078F23171C872D114FC45227ED763952601F0489E5FED2550';
wwv_flow_imp.g_varchar2_table(34) := '6C917587E3367F95141160E290B44ABEE2B188002252DCEEDEE214F769BDBB0424009E7D579C1C0B712BE0B9090611298A004F069813F07D2E9517978004A005FE4B7B578CFD702BC0ECBC5DEF4A2A11E88AA79AD55302D08C5F696E26048BF30188409D';
wwv_flow_imp.g_varchar2_table(35) := 'D9F9D21304DA281108033AE65924002DD1673EA02802AFBC7ADA48045A02AE626B119000D4C2365FA6A208900B1108F57480F3F9308D047C504CB30C0940CB7E2913019E0E94BDBEDB72551A152F1168842FD9CC128000AE2913014E8B10FCECE76F98AE';
wwv_flow_imp.g_varchar2_table(36) := '8C08240278CDAFC52E4D0210C80388C0F2FE43C69D17E0D46F9FBD6410023B22485D0C240278AD3F260108EC4B840011705F18B255400830C400E3C9018628B876F183CB5127132502D663DD4F2500117C8808F0C21042804DAA02EF106088826B4C2462';
wwv_flow_imp.g_varchar2_table(37) := '888415864965B4B55D22D016D9B0E54A00C2F2DE72368400B3B706D3C4604B4667C50A430C319008388EA8B198421609400A5E18D40121C010036C69EFCA70BEA08A285831605460027D24028140B7741A09404B609B163B7C9BF0BE6553FC95DE0307F6';
wwv_flow_imp.g_varchar2_table(38) := '9923DF79DE3C73F849F347DF787C68C5732104764450DCD7C6BA44A00DAA61CA940084E15CEB2CC51FE320F80F3FFDCD61590F2CEF317FF8078F0C0D41400C863B9CFF100226119D4DAD2D4A045A43DB6AC1128056F1D62F7C5AF097958A189409019388';
wwv_flow_imp.g_varchar2_table(39) := '8C0678725096CFE73689C0FC3453395202908A279C7A540D7E27EBC411014F0D42CC0D48045C6FA4BF2C0148CC474D82DF6D0A2382E26D01B7041201979296250009F5015FC16F9B2411B024944E222001984426F076DFC16FAB8F08F0C4C0AE936A2400';
wwv_flow_imp.g_varchar2_table(40) := '857896D29925000978A369F05F5DBB3EB5153C3190084C4594ED4E094064D7370DFED367DE36A74EBF652EBC7B696A4B240253F164BB530210D1F53E82FFCA954F862D3877FEBD613AED3F89C0343A79EE930044F2BBCFE0A709C5197FB6959944A08C4A';
wwv_flow_imp.g_varchar2_table(41) := 'B86DA99D490210C123BE839F370499EC9BB729E7DFF960DBA19A18DC86248B0D1280C06E6E23F8EDEBC1F3348539037BDB503C5E225024D2FF750940401FA716FCFC28C9D2DECDBF6160061F89C0004246FF2400819C9D64F0EF59317CEB70492260427C';
wwv_flow_imp.g_varchar2_table(42) := '523C8704208057520D7EDB74898025915F2A0168D9E7A907BF6DBE44C092C82B9500B4E8EFCBA75E090000098549444154AE04BF452011B024F24925002DF9BA6BC16F3148042C09BF69AAA549005AF04C5783DFA290085812FD4F25009E7DDCF5E0B738';
wwv_flow_imp.g_varchar2_table(43) := '24029644BF53098047FFF625F82D12898025D1DF5402E0C9B77D0B7E8B253511F8F4E6355BB5CEA429575402E0C13B7D0D7E8B26251158BF7DCBC0DBD64D693302128066FCCCAD1B6B864E698BE18B394DDECD6F9A7FF87AEF9EADAFF7DABA3549531381';
wwv_flow_imp.g_varchar2_table(44) := 'F5F55B4D9AA3BC77094800EE82A89310FCB79C2169D3E06D9ABFADE0B76C628BC0CAC17DB62A46B70263148D16240035F1E516FC16534C1178FADB4FD86A0C475D5D18058C2B9CE88204C0836396EFBFCFF471D83F098D6F1138F5CB73E69FFFE5BF0C7F';
wwv_flow_imp.g_varchar2_table(45) := 'C0E4673F7FD3DCBEFD59E9A91F7BF441A35140299ADA1B250035D071E57187FE07BF7270EE528ADFC74F7DD83FA961BE4480E07FE3BFCF9B8F3FF9BFE1A9DE3EFB6BF3E39FFE62B8ACFFDA272001A8C1F8F3C14CB4CDF6F8570F0CFF1A8F5D9F96F625F8';
wwv_flow_imp.g_varchar2_table(46) := '6D1B7D8800BF3F60CBB3E9952BD7CDFB1757EDEA96F4A19507B6AC6BA51981C566D9F3CCED5EFDBFBCEBF7E682D0B7E0B78D6E2A021B1B776C515BD28F2EFFEF9675BBF2C8C307EC62F269172A280168E8A5AF1DFACACC12AE5CF9D8B83FC3D5D561FFA4';
wwv_flow_imp.g_varchar2_table(47) := '863611819583FB4B8BFD9327BF5ABAFDD287574AB76B633D0212807ADC2AE55ADCB1737C7CDF82DF36ACAE081CFDABA7CC8307F6DA6286E953DF7AC2ECDCF9E5E1B2FE6B978004A0225F26002B6631FC14F791EF3C6FF8EB3C4D9E16B4FD9CBF6ABB8AC7';
wwv_flow_imp.g_varchar2_table(48) := 'D7110102FDEF5FF873F3BDBFFC53F3DDBF78CA7CFFE8F3E6F09F6D3EEE2B9EE337AB57C79B76ECD8355ED6423D0212808ADCE8E415B38C0F4708C62B33168A7306A907BF6D0E7C966AFCC6E0A1C756CCD71EFF7DF3F043CB66D2E7E20797CDEA47A33F84';
wwv_flow_imp.g_varchar2_table(49) := 'C2313B76EE2649D2BA52290940434F5DBBEEFF95D4AE06BF455957046CFE49E97BEFFF7ACB2ECEB36583562A1390005446660C57639BEDF66737ECA297B4EBC16F21109C4B35460266C2E7B5D367CDDB6737FFFEE1EE7BEF9F70A4365721B058E5601D3B';
wwv_flow_imp.g_varchar2_table(50) := '22B0CBE97CEFFCEA43F3C517B7473B1AFEDF97E0B7187C8900C1EFBE2F40F0EFBE6FF2AD823DBFD2D9042400B3194D3D62EDDA0D73F9CAE6C4D4D483A7ECEC5BF0DBA6361101EEF97FF89393C60D7E465FA907BF6D7B175209400D2FD1A9B90AD9AC67DE';
wwv_flow_imp.g_varchar2_table(51) := 'B83078CEFFB15DAD9CF635F82D08782D95DC0EF0EE3F57776B043C46D063AFBC7A7ACBA41FC1BFD4C2579D4DC61F09404DE717AF42E72E5CAC25027D0F7E8B171158DE7FC810C4761B2957776B043CC64C3FC67E6BE453F05B1AFE52094003964BCE558D';
wwv_flow_imp.g_varchar2_table(52) := '5B81D367CE9A0BEF5E32EBB7674F0C5E5DBB6E4EFEE2F581686C3ED6CAA19313C4EEE8C9CCF80C990C38936FC6A1DA5D838004A006349B85AB5AB1339F3BFF9EF9F7FF7CDD9C3BFFABA1103041E8DAEA47AB86ABFEA9D36F1944635CD6E099762E9D9CD1';
wwv_flow_imp.g_varchar2_table(53) := 'D3F26034003B8C207739B0CEF6A5BB810F67D3914FD7AA290168E8313AF3D2A0A39AC2E7C2BB1F0E85E0D5FFF8A5716D345FB079D527DBB0B367786F0B3B0CE14310309631B62BF0E91DED9A04C0035F3A2A9D9740AE521C57BAA58178D0D98D3E221081';
wwv_flow_imp.g_varchar2_table(54) := '8004C0237402D90A01C15D5634DBB1A541E073A5433C8C3E2210898004A005F00801C18D18604B04FBC086CB83A13EFB14F8A6779F2E36288800DC31E63593F18760C73246A0A65724102A66820840C5B6EB70111081400424008140EB34229022010940';
wwv_flow_imp.g_varchar2_table(55) := '8A5E519D3A47A0AB15960074D573AAB70878202001F0005145884057090411807F7DE968D64F01BADA3954EF780442C54C1001888751671681F60974F90CC10460C32C6814D0E59EA2BAF792403001E8253D354A045A2010F262290168C1812A5204BA42';
wwv_flow_imp.g_varchar2_table(56) := '2098002C982F4E75058AEA2902F31268E3B890B1124C0042BDDBDC864354A608F495403001E82B40B54B047C130879B10C2600A19E6BFA7686CA1381D00442C64A30010062C8D94DCE2713813609B45176E818092A006D00539922D02702212700E11654';
wwv_flow_imp.g_varchar2_table(57) := '0036CC172738A94C0444200D02410520E4BD4D1A78550B11A846E0472F1D3D5E2D47B3A3830A00550D7D8FC3396522E09B401BE5C5888DE00210FA1EA70D47A94C116883408CD8082E00219F71B6E1249529026D1188111BC10580798018439DB69CA672';
wwv_flow_imp.g_varchar2_table(58) := '45C0170162C35759F396135C00A8D8869E068041D65102ED54FBCE8976CA9D5E6A140188A174D33168AF08C425107AF6DFB6368A007072DD0640412602108873F5E7CC1105402F05E1009908C424104D00B80DD02820A6EB75EE3A04FCE7B97322D6F09F';
wwv_flow_imp.g_varchar2_table(59) := 'B64413004EBEA1C94030C844201A81A802A0514034BFEBC44910887BF507415401A0021A05404196238198437FCB3BBA00300A3026DE2CA805A154046611F0BB3F8D3E1F5D00808A126A421012B23C08C41FFA5BCE49080095D1AD0014643910E082974A';
wwv_flow_imp.g_varchar2_table(60) := '3B931100DD0AA4D225548F7609A431F4B76D4C4600A8D04819D30244BD6422E087403A437FDB9EA404804A4904A020EB1F81F4821FC6C909009592084041D61F0269063F7C9314002A26118082ACFB04D20D7ED8262B00544E220005596C02F5CF9F76F0';
wwv_flow_imp.g_varchar2_table(61) := 'D3AEA405800A4A04A020EB1E81F4831FA6C90B009544047EF4D29105BD31080D59CA0478A1ED8EB9F31C7D36E57ADABA7542006C654750F598D0F2509A1A813B277EFCD2F79E1BBDD3925ADDCAEBD32901A009888046039090852030CF39BA76D577DBD4';
wwv_flow_imp.g_varchar2_table(62) := '3901B095470846B7041A1158264AC312B081DFB5ABBE4BA9B302402310014C42000D5928027D087CCBAAD302601B81088C4C1385968952BF046CD073FBD9E52B7E914A2F04C06D94150266621919E03877BF9645605E02A3BE73E7047DA94F41EFB6BF77';
wwv_flow_imp.g_varchar2_table(63) := '02601BC74C2C6280E3506DC4001B39D51EA554043609D03730029E3E33EA3B478FD397368FEAD7526F05A0E826C4001B39F5C8024E4610309C8E15F368BD7F04F0B3357C4F3FC06CC0D33FFA1CF0458F662300C586E3640401C3E9189DC01A9DA2CCE834';
wwv_flow_imp.g_varchar2_table(64) := '329EBCA469653E639BF52B7EB686EFE90758B17FE4B29EAD00CC72309DA2CCE834B2A3C7536550E633B6CDF277717F2EEB12805C3CAD768A400901094009146D12815C08480072F1B4DA2902250424002550B4296F0239B55E029093B7D5561128109000';
wwv_flow_imp.g_varchar2_table(65) := '148068550472222001C8C9DB6AAB08140848000A40B49A3781DC5A2F01C8CDE36AAF08380424000E0C2D8A406E042400B9795CED1501878004C081A1C5BC09E4D87A09408E5E579B45E02E0109C05D104A4420470212801CBDAE368BC05D021280BB2094';
wwv_flow_imp.g_varchar2_table(66) := 'E44D20D7D64B0072F5BCDA2D02030212800104FD13815C09480072F5BCDA2D02030212800104FDCB9B40CEAD9700E4EC7DB53D7B021280ECBB8000E44C400290B3F7D5F6EC094800B2EF027903C8BDF5FF0F0000FFFF11082E4D00000006494441540300';
wwv_flow_imp.g_varchar2_table(67) := '9D3A53D35EF8BFA80000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(19418606415378545984)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF40000021A494441547801EC955B2B445114C7FFC9C810B9944B382E531A3523C483224A79205FC00790071F87179E3D78F0241E945B9417299932947B91EB6030C5E498';
wwv_flow_imp.g_varchar2_table(2) := 'FFCEE1B4ED997D5C4AE99C66CD3AFBB2D6FAADB5CE3E27AD7F70D2FC4B49C31F5F2E805B01B7025FAAC0F3730CB1876B21A94E2FF7657A62A0A4DAC735C7000CDCDDE9C3D040177ABA03F019E960203A91C528CD426B8B1F919B98BCF469EC18C09B5D80';
wwv_flow_imp.g_varchar2_table(3) := '99D9101697375153558CCEF620FCBE1C25C4C55504CBAB1BA0CDA788D2846300DAD1E1EE515C40704C086ABBB05271330F14FB7CB27B2D001DB2DCD47462E9BD8333500A723F5C708D90DCE7543EAC9358A4677861541421505784C66089D056E66C05DE';
wwv_flow_imp.g_varchar2_table(4) := 'AEEF04A7A916C0E3F1626D7D5FF4BCA9BE5468664E634A735335A2B727F86AE6B4A56801B8E9FAEEE5BDEF1C33738A75DF1034B447937B55E2088055E0C3373C3A87F189050163AF025BC216B10DAA20A9E61C01D81DE4E7E5C3282F4378FB5480586BDF';
wwv_flow_imp.g_varchar2_table(5) := '85700CC0EC6A2A0BE1AF3510DE3912FAF0F8F2C7108E0054C10911BD7F4168EBFC47105A8064C1F70EAFC493CFA75F86E8680B88E39AEC556DB58D5A0B20979D995BC1E9806287304D1353D34B2044FCE917BE0591DB47C6103D5705178B893F0B626925';
wwv_flow_imp.g_varchar2_table(6) := '84BEDE0E50732EB194F2A7AD4034119F81F9719133973D33208FEBC8D83CC2BB51795939D602F01D707A698A8F0B0328BD4893DC473B695A39D40228AD7E71D205702BF0FF2BA03B30AF000000FFFFE1751C9C000000064944415403001B8C3F109C3C63';
wwv_flow_imp.g_varchar2_table(7) := '4C0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(19418605507244545983)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801EC9DEDAF24C775DE4BD22ECD153D21B92457E12A921591104531B662D3B2C0C06B9A4E10D8408C089101C19103E4631004B003C47F85F28130';
wwv_flow_imp.g_varchar2_table(2) := '8220C897BCC08CC19814E8404A6C057C5D0A944491924C53A42872452DE9A5972F976428EEDDEC254DDF67EEEDBB7DE7CE4C5775577557D5F90DB66EF77457579DF33BBD739EAEAEE979FF3FFF5777BF478101E700E700E700E700E780AD73E0FD8E1704';
wwv_flow_imp.g_varchar2_table(3) := '20000108400002C6083887003017721C860004200001082000380720000108400002E608C861460044810201084000021030460001602CE0B80B0108400002D609ECF88F00D8E1C05F084000021080802902080053E1C6590840000210B04EA0F11F01D0';
wwv_flow_imp.g_varchar2_table(4) := '906009010840000210304400016028D8B80A0108400002D6095CF41F017091056B108000042000013304100066428DA31080000420609D40DB7F04409B06EB108000042000012304100046028D9B1080000420609DC07EFF1100FB79F00E021080000420';
wwv_flow_imp.g_varchar2_table(5) := '60820002C0449871120210800004AC1358F41F01B04884F7108000042000010304100006828C8B1080000420609DC041FF11000799B005021080000420503D010440F521C6410840000210B04E6099FF08806554D806010840000210A89C0002A0F200E3';
wwv_flow_imp.g_varchar2_table(6) := '1E04200001085827B0DC7F04C0722E6C85000420000108544D0001507578710E0210800004AC1358E53F02601519B6430002108000042A268000A838B8B8060108400002D609ACF61F01B09A0D7B20000108400002D5124000541B5A1C830004200001EB';
wwv_flow_imp.g_varchar2_table(7) := '04D6F98F005847877D108000042000814A0920002A0D2C6E4100021080807502EBFD4700ACE7C35E0840000210804095041000558615A72000010840C03A812EFF11005D84D80F010840000210A8900002A0C2A0E21204200001085827D0ED3F02A09B11';
wwv_flow_imp.g_varchar2_table(8) := '3520000108400002D51140005417521C820004200001EB047CFC4700F850A20E042000010840A032020880CA028A3B1080000420609D809FFF08003F4ED4820004200001085445000150553871060210800004AC13F0F51F01E04B8A7A10800004200081';
wwv_flow_imp.g_varchar2_table(9) := '8A0820002A0A26AE4000021080807502FEFE2300FC595113021080000420500D01044035A1C4110840000210B04E20C47F0440082DEA420002108000042A218000A82490B8010108400002D60984F98F0008E3456D084000021080401504100055841127';
wwv_flow_imp.g_varchar2_table(10) := '2000010840C03A8150FF1100A1C4A80F010840000210A8800002A08220E2020420000108582710EE3F02209C1947400002108000048A278000283E8438000108400002D609F4F11F01D0871AC7400002108000040A278000283C80980F0108400002D609';
wwv_flow_imp.g_varchar2_table(11) := 'F4F31F01D08F1B47410002108000048A268000283A7C180F0108400002D609F4F51F01D0971CC7410002108000040A268000283878980E0108400002D609F4F71F01D09F1D47420002108000048A258000283674180E0108400002D6090CF11F0130841E';
wwv_flow_imp.g_varchar2_table(12) := 'C7420002108000040A258000283470980D0108400002D6090CF31F01308C1F47430002108000048A24800028326C180D0108400002D6090CF51F01309420C7430002108000040A248000283068980C0108400002D6090CF71F01309C212D400002108000';
wwv_flow_imp.g_varchar2_table(13) := '048A238000282E64180C0108400002D609C4F01F011083226D400002108000040A238000282C60980B0108400002D609C4F11F01108723AD400002108000048A228000282A5C180B0108400002D609C4F21F01108B24ED400002108000040A2280002828';
wwv_flow_imp.g_varchar2_table(14) := '58980A0108400002D609C4F31F01108F252D410002108000048A218000282654180A0108400002D609C4F41F011093266D410002108000040A21800028245098090108400002D609C4F51F01109727AD410002108000048A20800028224C180901084000';
wwv_flow_imp.g_varchar2_table(15) := '02D609C4F61F01109B28ED410002108000040A20800028204898080108400002D609C4F71F01109F292D42000210800004B2278000C83E4418080108400002D609A4F01F0190822A6D4200021080000432278000C83C4098070108400002D609A4F11F01';
wwv_flow_imp.g_varchar2_table(16) := '90862BAD42000210800004B2268000C83A3C18070108400002D609A4F21F01908A2CED4200021080000432268000C8383898060108400002D609A4F31F01908E2D2D43000210800004B2258000C8363418060108400002D609A4F41F0190922E6D430002';
wwv_flow_imp.g_varchar2_table(17) := '1080000432258000C8343098050108400002D609A4F51F0190962FAD43000210800004B2248000C8322C18050108400002D609A4F61F01909A30ED4300021080000432248000C8302898040108400002D609A4F71F01909E313D40000210800004B22380';
wwv_flow_imp.g_varchar2_table(18) := '00C82E2418040108400002D6098CE13F02600CCAF401010840000210C88C000220B380600E04200001085827308EFF08807138D30B042000010840202B020880ACC281311080000420609DC058FE2300C6224D3F108000042000818C082000320A06A640';
wwv_flow_imp.g_varchar2_table(19) := '00021080807502E3F98F00188F353D41000210800004B2218000C8261418020108400002D6098CE93F02604CDAF405010840000210C884000220934060060420000108582730AEFF08807179D31B042000010840200B0208802CC280111080000420609D';
wwv_flow_imp.g_varchar2_table(20) := 'C0D8FE2300C6264E7F108000042000810C082000320802264000021080807502E3FB8F00189F393D4200021080000426278000983C0418000108400002D6094CE13F02600AEAF4090108400002109898000260E200D03D04200001085827308DFF088069';
wwv_flow_imp.g_varchar2_table(21) := 'B8D32B042000010840605202088049F1D339042000010858273095FF0880A9C8D32F042000010840604202088009E1D33504200001085827309DFF0880E9D8D3330420000108406032020880C9D0D3310420000108582730A5FF088029E9D33704200001';
wwv_flow_imp.g_varchar2_table(22) := '0840602202088089C0D32D0420000108582730ADFF088069F9D33B042000010840601202088049B0D3290420000108582730B5FF0880A92340FF108000040610D8DADA746FBD79C66DBCF2DCBC6CBEBD31A0350EB54400016029DAF80A01085443606B37';
wwv_flow_imp.g_varchar2_table(23) := 'F1BFF5C619B7756173CFAFCD73AFCF8580F6EF6D64254302D39B8400983E065800010840C09B8012BBAEF81713FF6203F3FDDB2261713BEF21D010400034245842000210C898806FE26FBB800868D3C86B3D076B10003944011B20000108AC20D027F1B7';
wwv_flow_imp.g_varchar2_table(24) := '9B4204B469B0DE26800068D3601D0210804026048626FEB61B8880368D1CD6F3B0010190471CB002021080C09C40CCC43F6F70F70F226017048B3D0208803D14AC40000210988E40AAC4DFF60811D0A631DD7A2E3D2300728904768C4E401FB82AFADEB4';
wwv_flow_imp.g_varchar2_table(25) := 'CA7C66F59B67E6DFA96ED63776BF5BAD65B3ADBDD4712A5BCCB61E3D7EB574A873677E4E2D7C9D2F957F88805464CB6B1701505ECCB0B807017DC8AACC3F68B793FCC67662D707A18ABE37ADA2EF522F9676578BFBF45EC7A9A81DB5A9A23E240A54B610';
wwv_flow_imp.g_varchar2_table(26) := '066D84ACB708E8DCD0B9A27347E7526B57D0EAB16357B95B4FDC3C2FBE07CEFBE4DCF4C515B95E3ECD2100F28905964424A00F57157DC06EB492BD3E6855227675A029B52F51A0A20F5AF52F31A072A0321BCC11D8DA4EBC3A2F756EE85CE90BA049FC27';
wwv_flow_imp.g_varchar2_table(27) := '6EF9B4BBFAE8E5F32221E0DBDEF973AFFB56A55EA50410009506D6A25B7B1FACDB57F8FA705519F2011B93A1C480CA86C4C8B67D88819874CB686B2B51E26F7B2F21E02B0272F9BFD1B6DFC27A4E3E2200728A06B6F422B0F8C19AFB079BEC6BC4808480';
wwv_flow_imp.g_varchar2_table(28) := '4A2FC739A808028BE7675FA317AFF857B513220256B5C1761B04100036E25C9D97CD87EA86AEA8479A3C9502A284808AFC4008A4203C5D9B5B235CF1AFF2EED557DF5CB56B6FFB910F5EB9B7CECA5804F2EA070190573CB0A68340AC0FD58E6E26D9DD16';
wwv_flow_imp.g_varchar2_table(29) := '028881494210A5D358E7A8EF157F14A369C424010480C9B097E774AC0FD5123C971098177ED6B58470EDD918EB1C1D9AF89F7EE6B47BF2A967F7EC5AB6A2ABFF23971D5DB68B6D0909E4D6340220B78860CF3E02B13E54F735DA7A73FCDAAB9CCA676EBE';
wwv_flow_imp.g_varchar2_table(30) := 'C1A97CFE7327DC62F9FDDFFB2DF73BBFFDEB07B6ABBE8A8E5769351B6555226063FB1607A3015170266D24C5ACFEA406D33804B6092000B621F02F4F024A7C3167F22B492B6137095E89FD8B5FB8CDA9FCEA899F752A1FFFD887DC62119D6B3FF4D307B6';
wwv_flow_imp.g_varchar2_table(31) := 'ABBE8A8E57517B2AEA4345FDE9D8A10521309460BAE3B776EFF36B6267DF5E865EF1B7FBE5EABF4D23B7F5FCEC4100E41713F316351FAA4A7C436128092BE12B312B492B6137097E68DBAB8E571F2AEA4FFD4A0CA8ACAAEFBB5D3C361811F0C5354ABD77';
wwv_flow_imp.g_varchar2_table(32) := '2E6CBABEC93F66E21FC5593AA98E0002A0BA9096ED508CABFEC5A4AF843F251589019558624042409CA6F489BE770828163B6BFE7F53257EAEFEFD633045CD1CFB4400E4181583366DED0EA5F6F94015AEDC92BE6C5A562404541A31B0AC8ECF3671D27D';
wwv_flow_imp.g_varchar2_table(33) := '679FBAD4C98340AAC49F87775851220104408951ABD0E6BEF7FA9BC4AFE1F6A9AFF443C3D216027D6E1168E879835B02A1D847AF3F46E2E7EA7FF4B0067698677504409E713165559FE1EC9213FF627025045424025416F777BDD768401F865DEDB27F38';
wwv_flow_imp.g_varchar2_table(34) := '013D96B77956FFF0D668010271092000E2F2A4B51E04DE79E77CD0519AD457E2157F979312012A7D4500B704BA088FBF5F8FE54DDD2B57FFA9090F6F3FD7161000B94606BB5612B8FB9E93EE81934FACDC5FFA0E89803E7304744B0011507AF4B11F02E3';
wwv_flow_imp.g_varchar2_table(35) := '1140008CC79A9E5610B8B4C733C91F7DEC07EE4BB7DF851058602A11A079015B5B9B0B7B785B2301AEFE4B886ABE362200F28D8D19CB0E1F3EE2F468D23E0E4B08D43C1A20261A1108BD2DA04995CC0B103D0A0420B08A0002601519B68F4A40CF251F22';
wwv_flow_imp.g_varchar2_table(36) := '022C8C0668EE83263FFA064693031909F0A5555E3DAEFECB8859CE562200728E8E31DB24028E5E73DDA0D1809A8580BEE6A8C98F21A3011A09400418FB8F84BB10F0248000F00445B5F1084808CCAE383E48087CEDDE6F553B3F20F4960022C055F7E2EA';
wwv_flow_imp.g_varchar2_table(37) := 'BF9490E66D270220EFF898B56E3E2FE0B2A3BD45C0F79E38ED6A9E1FD04704983D99701C0210584A0001B0140B1B7321A0D1006E0B2C8F864480E6052CDF7B702B5F113CC8A4C42D5CFD9713B5DC2D4500E41E21EC9B134008CC311CF8A37901BE22405F';
wwv_flow_imp.g_varchar2_table(38) := '1144041C40C8060898258000301BFA321D9710D0B7050E5F72A49703CD6D8153CF9FED757C8E07858A00BE1E986314FD6CE2EADF8F531EB5F2B70201907F8CB070818044C0ECF2619304EFAEEC6982212280AF072E9C50BC858051020800A381AFC16D09';
wwv_flow_imp.g_varchar2_table(39) := '01E6075C8C648808D037032E1EC95A0904B8FA2F214A176D2C610D01504294B0712D0184C0453C1201BECF09603EC0456EAC41C022010480C5A857EAB38480E607F475AF991FD0F7F85C8ED3B7037C44802605321F2097A8ADB783ABFFF57CF2DB5B8645';
wwv_flow_imp.g_varchar2_table(40) := '088032E284959E042402B82DE09C4480CF6383990FE07962510D02151240005418545C720E21E09C1E1BEC732E9C3FF7BA4F35EA4C4480ABFF89C00FE8B694431100A5440A3B7B119010980D7CACF01D77DE5FEC63857D9E11A05B01FC5E804BF2BAFB4F';
wwv_flow_imp.g_varchar2_table(41) := 'EE7343CB934F3D9BC4361A8500028073A07A02431F2B7CE6A5D78A7DACB0EFA4404601CAFD6FA0792F12BAE57A509BE5E5F88300282756583A90803E242DCE0FF0990FC02840F8C9C5A84938338EC88B000220AF7860CD08042C0A815B3EFBA94EB28C02';
wwv_flow_imp.g_varchar2_table(42) := '7422DAABA0E49FC3B314B8FADF0B49362B2519820028295AD81A958084C0FC03F48357F66AF2D6D7C00000100049444154B7F9DAE003279FE875FC9807E95640D7B702340AC0D702BBA3924BF2EFB6941A10584F0001B09E0F7B2B27301701037E765822';
wwv_flow_imp.g_varchar2_table(43) := '40A50411E0330AA0AF05561EF241EEE594FCE7E275FBDC1DE4100747265056730880B2E285B589084808D43E3F40A3005E0F08DADA4C44B9EC66734AFEFA312C9DB36513C5FAA9092000A68E00FD6745401FAA438540CEA3019A10D8059CB9000709E592';
wwv_flow_imp.g_varchar2_table(44) := 'FC95F855F4635807AD64CBD4044AEB1F01505AC4B077140212021A62D5876D6887BA25F05FFEFBFF0E3D6CB4FA5DA3009A0BA084379A41997724162113FE66571C771291298A12BF8AE30581080410001120D2449D042402F4612B2110EAE1AB1BE79C1E';
wwv_flow_imp.g_varchar2_table(45) := '20147ADC18F51905F0A7DC27F9EBB913FE3D50B31E02E5798200282F66583C320109015DCD850A013D4028D7DB013EDF0818197376DD91FCB30B090645268000880C94E6EA25D04708E876C0A9E7CF6607C5E71B014A80D9193E9241F23D74D89F2BFF91';
wwv_flow_imp.g_varchar2_table(46) := '82936937259A850028316AD83C2901098190D18047BEF9FD49ED5DD6B9BE11D0350A60753220C97FD919C3B61A0920006A8C2A3E25272011E07B5B40B702921BD4A383AE51008B930149FE3D4E240E71CE950901015066DCB03A1302120221A30199983D';
wwv_flow_imp.g_varchar2_table(47) := '3743A300F315FECC0990FCE718F863880002C050B071350D018980AEAF0BE6380F4034B80D200ACE91FC7738F0B71F81528F4200941A39EC864004023EB701227493751324FFACC383710909200012C2A5693B0474BFBC446F7D6E03284196E89B8FCDF2';
wwv_flow_imp.g_varchar2_table(48) := '8DD9FE3EA4A8B39A40B97B1000E5C60ECB3321E0F30B7A3E89762A77ACDE0620F94F75C6D16F2E041000B944A2003BE61F986F9E714A782A05983C8A89A5FF82DE878F5F3D0AA79C3A999FCB6F9CF1366976C571C7F7FC1DAF25044ADE840028397A23DA';
wwv_flow_imp.g_varchar2_table(49) := 'FED676E2D750A986BA95F054B4CDBA10F0F1BFEBD9FB23867169571FFDC8B1A5DB9B8D8A79B35EC392E45F4314F121060104400C8A95B7A124B72C09689B8480F6578E60A57BF27FE5CEDD1D3ECFDEDFAD3AC9C2E7F68492E624C645EE547E48C8FA363B';
wwv_flow_imp.g_varchar2_table(50) := 'E3CADFF15A47A0EC7D0880B2E3378AF55D494EFB375E796E7E6B60148332E9C447F8E47EF5DFA0EC9A07D0D42B79B9B5B5E948FE254710DB63134000C4265A597BFAD0F475C992101017F9DBC526F7ABFFC6FEAE7900EF5CD86CAA16B954BC48FE45862E';
wwv_flow_imp.g_varchar2_table(51) := '6BA34B370E01507A0433B45F895157C72A199A17C5249F8458CAD5BF8074CD0378E79DF3AA566421F91719368C1E8100026004C82577E193E896F9371701E75EAFF2B680848DFC5BE6777B5B2957FF6D9B6B5B27F9D716D19CFC29DF160440F931CCDA03';
wwv_flow_imp.g_varchar2_table(52) := '25CA8DCAE607C8A72EE8255DFD77F9A2FD9AF0A96549658B7BFE25850B5B272080009800BAC52E9534372A1002BAFAEF8A9F927FCCABFF317E47C0E79B005D7EE7B47F8BE49F5338AAB4A506A71000354431A10FB1EFFD4A08F824D1842E0D6A5AF67735';
wwv_flow_imp.g_varchar2_table(53) := 'D0753FBDEBF866FF1D77DEEFBE74FB5DEEEE7B4ECE970F9C7CA2D9956459CB370148FE494E0F1AAD900002A0C2A0C67429C5D0AF92E84681A3013EC24557FF31AEA695FCCFBCF4DABE503EFAD80F461102FB3A6DBDD9DABEAA6EBDCD72553632DB3FCBD0';
wwv_flow_imp.g_varchar2_table(54) := '5466541DEE2000EA88E3645EFCFEEFFD9653D2EB6340494240C95FF676F91963E85F57FA8BC9BFDDEFD442A06D4B4EEB24FF9CA2812D251040009410A5CC6D54D2B32204D685A2AF105AD7E6BA7D1202120BEBEA58D947F2B712E93CFCACC50A04402D91';
wwv_flow_imp.g_varchar2_table(55) := 'CCC00F098121495057D8BAD2CEC0957D26C826D9B66FE39237F27FC9E6A49B2402344FC0B21020F9273DC568BC620208808A833B856B4A82B58D06F824FF21C267314E7D26114A0868DEC04B677FB2D85CD5EF49FE55873753E7EA310B01504F2CB3F2A4';
wwv_flow_imp.g_varchar2_table(56) := '1621A0ABFF2EB04AFEF2B7AB9EEF7E4D22549BBEF59B7A9A3770DF038F366F8397A53D0E98E41F1C620E80C03E0208807D3878139B8012E3E73F7762D04441256195D8B6F9B4E773F52F1F7DDA0AA9A336FB8A80319E1B10E24B8ABA24FF145469D38740';
wwv_flow_imp.g_varchar2_table(57) := '4D751000354533535F7445DB37A1C92525E179797B436F472B3EA2A34F92F67540CC86DC4EF1EDA7B47A24FFD22286BDB9124000E41A9942EC0AB9DA1C9AD0240236467A7E8092BFFAEB0A837CEAAA3374BFFA081102125C43FBCCF5F8AD2D7ED237D7D8';
wwv_flow_imp.g_varchar2_table(58) := 'D8B0AB2E2F110075C533BA37872F3912BDCDD084B6688012F3466221E0F304C49457FF8B3EEBBDB8A9CF754FECD37ED5ADB16C91FC6B0C2B3E4D48000130217CEB5DFB24B4758C240474A5AEC4B0AE5EE8BE799B17363B0F93FD9D952257509F5FFCC26D';
wwv_flow_imp.g_varchar2_table(59) := '4BE7544818687FE42EB3684E31E6097F5984C2B411B5398F00A82DA291FD3974E8D2C82DEE6F4E096B5542DB5F73F93B8900250625EDE535C2B7AACDAEA3A6BED21637DD16D004CBA6886397DD25EE27F99718356C2E810002A08428656CE3E9175E8E62';
wwv_flow_imp.g_varchar2_table(60) := '5D93D0FA265625ED8D08B7057C84846C94BD311CD71C0A3DC447A54F7BBADFDF943EC7E77ECC16C3FEB987C8907DF5B98A00A82FA6513D3AD43107E02FCFBC1AB53F25565DD92AC9F66978A810D0F15DFDCAC6AE3A5DFB95F8F5043FFDD29F1EE2A3A2F7';
wwv_flow_imp.g_varchar2_table(61) := '7D8540577F25EE27F99718356C2E890002A0A46819B25549B6AF08102625729FAB79D56D8A4FFD213635FD68A9C4AFE5624108EC1021F9EF70E06F3E046AB4040150635447F4494F9F4BD59D44C058A3014AFE120D5DBEC8A6AE3A5DFB7DAEF22504544F';
wwv_flow_imp.g_varchar2_table(62) := '23055DEDD5B69FE45F5B44F127570208805C2393895D870F777F0D30759252D24D2D047C927FACAB7FDFD04A0468A44042C0F798D2EB91FC4B8F60ADF6D7E91702A0CEB846F52AC5B300FA182821A019EF7D13B192FC5B6F9E71BADA6FFA9F279CED6DCD';
wwv_flow_imp.g_varchar2_table(63) := 'FB55CB985FB10BFDB11F09010BF303E6B178E3CCAA101CD83EBBE2B8F311A88E170420B094000260291636B609747D15F0916F7EBF5D3DE9BA66BC4B08F415015B17369D84C0C62BCF39157D8550DBBA8CEEFAA19CAEE3DBFBE58304457B9BCFBA8440CA';
wwv_flow_imp.g_varchar2_table(64) := 'D1802E61E2F370241F3F96D5D962B6FF322C6CCB8440AD6620006A8D6C44BFBABE0990721EC02A37240286DC1658D5EEB2ED121BEA6FD9BEBEDBBEF885DB5C5F1170EAF9B37DBBCDF238927F9661C1280304100006823CD4459F61D6A9929212736A21A0';
wwv_flow_imp.g_varchar2_table(65) := '3E86325C76BC4480C4C5B27D56B691FCAD44BA643FEBB51D01506F6CA37AD6350FE0EC2B3F89DA5F68634AD24AA62AA1C7AEAB1FBBBDC5BE6477A88089F5F0A5455B746B62715BFBBD6E952861B7B70D59575BBA05E3DBC68C7BFE8E170462124000C4A4';
wwv_flow_imp.g_varchar2_table(66) := '69B8AD53A74E4FEEBD92A94AACA4AD76D4DE188EA91FDF098EAA9BCAA63EB725FAD842F2EF438D63A62050739F08809AA31BD1B74B3F78E5DAD6340FE0A5B3D38E0234062A41865E5537C736CB31937FD3A7AEC065BBFA6EB62D2ED7ED5BAC9BE2FDF973';
wwv_flow_imp.g_varchar2_table(67) := 'AF0F6E96E43F18210D40200A010440148CF537E2330FE0F9D3794D4E53320D1502BA02D695B88E9D2AAAEABBB15BF6C80E2DC7B0EB96CF7E4ADDAD2C436F0390FC57A265479604EA360A0150777CA37AD7350F2087DB00CB1C5E9650DBF5945C55946035';
wwv_flow_imp.g_varchar2_table(68) := '314F57E2EDFD53ADCB6ED92331A0E51876F9F4F1CE85CD5E4848FEBDB07110049211400024435B5FC33EB701A6FA36800FED7642555255C2D752C955C527F9F9F4D3D4118B3BEEBCDFE9213E2A29BFC3DFF419632931B4AE1D3D4761DDFE65FB48FECBA8';
wwv_flow_imp.g_varchar2_table(69) := 'B02D7702B5DB8700A83DC211FDF3B90D30E6438186BA163BE1B7ED51B2D7637C3537A2D9AE07F9942004BA6E03C89FF6D314F57E5D21F9AFA3C33E084C470001301DFB227BEEBA0DD04E78453A18C96825FB554D699F4606241256D59972BB8F30F21D05';
wwv_flow_imp.g_varchar2_table(70) := '20F94F1949FA1E46A0FEA31100F5C738AA875DB701D459AE894DB68D5134F4DFD58F84928440AEAC7CBE6DD0350A40F2EF3A0BD80F8169092000A6E55F5CEFBA0DD0350AA0C4569C6313192C5639DE16D07C099FB9004AF2CBD0693B0FF95946866DA510';
wwv_flow_imp.g_varchar2_table(71) := 'B0602702C0429423FBC828C07AA03E43E88B2D3442C067F460F1D854EF7DE60228C92BD9B76DD07B6D6F6F5BB73EE3097F8E1704A620800098827AE17DFA8E029C3BF776E19EF637DF67087D59EB9A38B86CFB14DB2464BA46016457FBE140247F11A194';
wwv_flow_imp.g_varchar2_table(72) := '4FC0860708001B718EEEA5CF28C0C38F3C19BDDF521AD4107A5F1150DA28801E0EF4D69B671CC9BF94B3133B21B0430001B0C381BF81047C4601BEF7C4699753320B7471707589003D67205408A4FAB19F3E0EF98E02CC45C01B67BCBB9831ECEF78E54B';
wwv_flow_imp.g_varchar2_table(73) := 'C08A6508002B914EE0A7CF284049CF05488068DE645F21303F38833F7A4892CFAD005F5367247FC70B0239104000E41085426DF01905D0D7DD72FDAADBD8D82504341AD0954C556F6CDBBAFAF39910D8D586F6CF48FE8E57EE04ECD88700B013EB249EFA';
wwv_flow_imp.g_varchar2_table(74) := '8C026886BBE55B016DF04AEEBAA29610686F6FD6576D6FF64FB5D4AD003D3A7948FF3392BFE305819C082000728A4681B6F88C02C82D6E0588C2C52221D0CC0F50D25772D57B6DBF582BAF358900D9DAC7AA19C9DFF12A8380252B110096A29DC8579F51';
wwv_flow_imp.g_varchar2_table(75) := '006E052C87AF84AFA2E4BABC465E5B656BA8089891FC1D2F08E44800019063540AB349A300473E7865A7D5BA15F0D453A73AEB51216F02A122A0EFCF07E74D01EBEA2460CB2B0480AD7827F3F6C865475DD72382D5F957FEEC71D35F0D14831A4A8808D0';
wwv_flow_imp.g_varchar2_table(76) := '0F0775FD6E400D4CF00102A51140009416B18CEDF5B91520F31F7CE8312D2885134004141E40CC3F40C0DA060480B58827F4D7F756C0AB1BE7DC1D77DE9FD0129A1E8B0022602CD2F40381F8041000F1999A6E51B7027CE6036852E0FFFCF2374CB3AAC5';
wwv_flow_imp.g_varchar2_table(77) := '7944402D91B4EE873DFF1100F6629EDC6389009FF9003F3EFDA24304240FC7281D200246C14C2710884A00011015278D35047CE70348047CEDDE6F3587B12C980022A0E0E061BAB38800016031EA23F8EC3B1F40A6E8478398132012E5174440F931C403';
wwv_flow_imp.g_varchar2_table(78) := '3B04100076623DBAA7BA15E0331F4086694E8044C04B677FA2B794820920020A0E9E59D36D3A8E00B019F7D1BC0E15017FF8477FEA1E79F4B9D1ECA3A33404100169B8D22A0462124000C4A4495B4B0984880035F0F0D7BFE3F805419128BB2002CA8E9F';
wwv_flow_imp.g_varchar2_table(79) := '25EBADFA8A00B01AF991FD0E15017A6C302260E42025E80E1190002A4D422012010440249034D34DA08F08B8FD3F7E95D1806EB459D74004641D1E8C7376112000ECC67E12CF4345C0D6854DC768C024A18ADA2922202A4E1A8340140208802818692484';
wwv_flow_imp.g_varchar2_table(80) := '40A80850DB12015FBAFD2E460304A3D08208283470959B6DD93D0480E5E84FE8BB44C0EC8AE32EF42521F01FFEF3BD7C5320145C26F511019904023320B04D0001B00D817FD310D0C38266DB22C0E7B1C1AEF5D2CFCB36DF1460A2600B4C21AB88804202';
wwv_flow_imp.g_varchar2_table(81) := '65C24CDB4E22006CC77F72EFE722E0F2E3CEF781416D83351AA02211A0D2DEC77ADE04100179C707EB6C104000D88873F65EEA96401F1120C72402549823201AE514444039B1AAD552EB7E2100AC9F0119F92F1170F49AEB7A8D06346EB48500A3020D95';
wwv_flow_imp.g_varchar2_table(82) := '7C9788807C638365F5134000D41FE3E23C9410E83B1AD0382B21A0A25101FDE4B0C4C0A9E7CF36BB59664400119051304C9982B30800CE812C0948040C1D0D681CFBF1E917E7CF12B8FB9E934E82403F3A2441A0DF1C40143494A65D2202A6E54FEF3609';
wwv_flow_imp.g_varchar2_table(83) := '20006CC6BD18AF630A81C669FDF2A04607F44D82461434C2A0192D9040582C120BEDD2B4C7320E0144401C8EB4459D485E0000100049444154E247805ACE2100380B8A202021A0DB022AA90C963068460B2410168BC442BB4834A8684441A5110C1209A9';
wwv_flow_imp.g_varchar2_table(84) := '6CACBD5D4440ED11C6BF9C082000728A06B6AC25301701971D9D4F124C2904D61AB164A784834A231824121A612051802058026DCD2644C01A38EC8A448066440001200A94A208344220D61C8154CE37A2A0110412032AA9FAABA95D44404DD1C4975C09';
wwv_flow_imp.g_varchar2_table(85) := '2000728D0C76791190186884404EA302CB8C6F4608343A2021A0B2AC1EDB760820027638F0373E015ADC218000D8E1C0DFC2094808A8942A060AC79FCC7C444032B4340C012601720ED44740424045626076C5CE6386437F6FC08DF8D2C840332A3062B7';
wwv_flow_imp.g_varchar2_table(86) := 'C574850828265485188A990D0146001A122CAB24A0DF1A9018985D7EDC4910A8E856814A6EA20021B0FA144404AC66C31E08F4258000E84B8EE38A252041A0D216051206B3EDD10295A9C50142C02D7D2102966261632001AA5F248000B8C88235E30434';
wwv_flow_imp.g_varchar2_table(87) := '5AA072E892236EEBC2A6378D9B6EBCDEA91C3B7695F7313E151102072921020E32610B04FA124000F425C7715512D8DADA746FBD71C6DBB75B4FDCEC3EF9898FCECB895B3EED3EFF4F7FCD695B4C412021C037062E8604117091056BA104A8DF26800068';
wwv_flow_imp.g_varchar2_table(88) := 'D360DD34813EC9FFEAA3971F60A66D12058B82E040C5800D12014C14BC080C117091056B10E84B0001D0971CC755452056F25F06A511041A1D183A322021C068C00E6544C00E07FEFA13A0E67E020880FD3C78679040CAE4BF88B31919686E132CEEF779';
wwv_flow_imp.g_varchar2_table(89) := '2F11A0DF1EF0A95B7B1D4440ED11C6BF9404100029E9D276F604C64CFE6D188BA302ED7D3EEB7ACCB06E09F03B03CE21027CCE18EA380783450208804522BC374360AAE4BF0858A302CDED81C57D5DEFF53B03DC124004749D27EC87C0320208806554D8';
wwv_flow_imp.g_varchar2_table(90) := '563D815C927F1BB48480E608B4B7F9ACEB9600220011E073AE58AE83EF070920000E32614BE504724CFE0D7289803EA30188801D82DC0ED8E1C05F08F8104000F850A24E3504724EFE6DC87D840022608720226087037FDB04585F460001B08C0ADBAA24';
wwv_flow_imp.g_varchar2_table(91) := '504AF26FC3971008B92D8008D8A18708D8E1C05F08AC2380005847877DD5102831F937F011010D89B02522208C57CDB5F16D390104C0722E6CAD8840C9C9BF090322A02111B6440484F1A2B62D0208005BF136E76D0DC9BF099A44801E20E4FBA343DC0E';
wwv_flow_imp.g_varchar2_table(92) := 'D8218708D8E160F72F9EAF228000584586EDC513A829F937C1D00384F41B0388808688DF1211E0C7895AB60820006CC5DB8CB73526FF76F010016D1A7EEB88003F4EB5D5C29FD5041000ABD9B0A75002B527FF262C88808684FF1211E0CF8A9AF5134000';
wwv_flow_imp.g_varchar2_table(93) := 'D41F63531E5A49FE4D5011010D09FF2522C09F55F935F1601D0104C03A3AEC2B8A80B5E4DF040711D090F05F2202FC5951B35E0208807A636BCA33ABC9BF093222A021E1BF4404F8B32AB52676AF27800058CF87BD0510C83DF9BFFBEE0577F291EFED95';
wwv_flow_imp.g_varchar2_table(94) := 'A79F399D842A22201C2B22209C1947D4430001504F2C4D7A927BF27F75E34D77CF571E762FBFFCDA5E79F2A967DDDD7F725F92782102C2B12202C29995710456761140007411627FB6044A48FE0F9E7C6C253F8D0AACDC39600722201C1E22209C194794';
wwv_flow_imp.g_varchar2_table(95) := '4F0001507E0C4D7A507AF24F1D3444403861444038B39C8FC0B66E0208806E46D4C88C402DC9FFF537CE25258B0808C78B080867C611E5124000941B3B9396D792FC15BC4F5CF7612D92164440385E444038B3FC8EC0221F0208001F4AD4C982404DC95F';
wwv_flow_imp.g_varchar2_table(96) := '40F5E33E5AA62E888070C2888070661C511E01044079313369716DC95FBFEA3766206FBCE163DEDDF12B823BA810013B1C4AFC8BCD7E0410007E9CA83521811A93BF7ED56F2CA4FA2AE2BA6F232CB30311B0430511B0C381BF75124000D419D76ABC22F9';
wwv_flow_imp.g_varchar2_table(97) := '0F0B659FE4DFF48808D8218108D8E150CE5F2CF5258000F02545BDD10990FC87211F92FC9B9E11013B2410013B1CF85B170104405DF1ACC61B92FFB050C648FE8D0588801D1288801D0EB9FFC53E7F0208007F56D41C8900C97F18E898C9BFB10411B043';
wwv_flow_imp.g_varchar2_table(98) := '0211B0C381BF75104000D411C76ABC20F90F0B6568F29F5D71DC1DBEE488F3792102762821027638E4F917AB4208200042685137290192FF30BCBD92FFE1236E76392220943C22209418F573248000C8312A066D22F90F0B7ADFE4DFF48A086848F82F11';
wwv_flow_imp.g_varchar2_table(99) := '01FEACC6AA493F6104100061BCA89D8000C97F18D4A1C9BFE91D11D090F05F2202FC5951333F020880FC6262CA2292FFB070C74AFE8D1588808684FF1211E0CF2A6D4D5A0F258000082546FD680448FEC350C64EFE8D3588808684FF1211E0CF8A9AF910';
wwv_flow_imp.g_varchar2_table(100) := '4000E4130B539690FC87853B55F26FAC42043424FC9788007F56296AD2663801044038338E184880E43F0C60EAE4DF5887086848F82F1101FEACA8393D0104C0F431306501C97F58B8C74AFE8D9588808684FF1211E0CF2A5E4D5AEA430001D0871AC7F4';
wwv_flow_imp.g_varchar2_table(101) := '2240F2EF856DEFA0B1937FD33122A021E1BF4404F8B3A2E674041000D3B137D533C97F58B8A74AFE8DD588808684FF1211E0CF6A684D8EEF470001D08F1B47051020F907C05A5275EAE4DF9884086848F82F1101FEACA8393E0104C0F8CC4DF548F21F16';
wwv_flow_imp.g_varchar2_table(102) := 'EE5C927FE30522A021E1BF4404F8B3EA5793A3FA124000F425C7719D0448FE9D88D656C82DF937C622021A12FE4B44803F2B6A8E470001301E6B533D91FC87853BD7E4DF7885086848F82F1101FEAC426A52B73F0104407F761CB98200C97F0518CFCDB9';
wwv_flow_imp.g_varchar2_table(103) := '27FFC60D444043C27F8908F06745CDF4041000E9199BEA81E43F2CDCA524FFC64B444043C27F8908F067D55D931A4308200086D0E3D87D0448FEFB7004BF292DF9370E22021A12FE4B44803F2B6AA623800048C7D654CB24FF61E12E35F9375E23021A12';
wwv_flow_imp.g_varchar2_table(104) := 'FE4B44803FAB5535D93E8C000260183F8EDE2640F2DF8630E05FE9C9BF711D11D090F05F2202FC5951333E0104407CA6A65A24F90F0B772DC9BFA180086848F82F1101FEACF6D7E4DD50020880A1040D1F4FF21F16FCDA927F430311D090F05F2202FC59';
wwv_flow_imp.g_varchar2_table(105) := '51331E0104403C96A65A22F90F0B77ADC9BFA182086848F82F1101FEAC5493329C0002603843732D90FC8785BCF6E4DFD041043424FC9788007F56D41C4E0001309CA1A91648FEC3C26D25F9379410010D09FF65A808D0FF49FFD66BA9891F3108200062';
wwv_flow_imp.g_varchar2_table(106) := '5034D2863E68DE7AE38CB7B7B79EB8D95D7DF472EFFA432B8626D7DCED9B5D71DC1D3E7CC495FE4204844730440484FC9F0CB784236A268000A839BA117D23F90F83192A4E6695247FB7FB4204EC82085804898037FD85798009D956C5B0380410007138';
wwv_flow_imp.g_varchar2_table(107) := '56DD0AC97F5878AD27FF861E22A021E1BFF415015B17369DFE9FFAB74C4D08388700E02C584B401F2A21438CB90FABE76EDFACB22B7FB7F042042C00F1782B1170FCDAAB3A6B86FC3FED6C2CEB0A18178B00022016C94ADB09F950C93DB9E66EDFACF2E4';
wwv_flow_imp.g_varchar2_table(108) := 'EF765F88805D10018B2F7EE136E7230236DFDE086895AAD6092000AC9F016BFC7F2BE0BE62EEC93577FB664692BFDB7D21027641042C6EF9ECA73A6BBFF3CEF9CE3AA557C0FE78041000F15856D592AE24745FD1C7A9DC936BEEF6CD8C257FB7FB4204EC';
wwv_flow_imp.g_varchar2_table(109) := '82F05C7CFC631F729FB9F986B5B5F57F56B7EDD656622704760920007641B0B84840C97FF3DCEB1737AC59CB3DB9E66EDFCC68F277BB2F44C02E08CF85E60374553DEFF97FB7AB9D3CF763554C02088098342B698BE4DF2F90CCF6EFC70D1110C68D5180';
wwv_flow_imp.g_varchar2_table(110) := '305ED45E4D0001B09A8DC93DBAFAF771FCA61BAFE7213F2D5024FF168C1EAB358A80F7FEFAAF9D4A0F1C6B0FF9E8478EADDDAF9DEF5CD8D4A2BA824371092000E2F22CBE359FAB7F25FF4F7EE2A3A3F91A9A5C19F61F2D34513BAA41043C7FFA65F74777';
wwv_flow_imp.g_varchar2_table(111) := '9D74FFF50FFFCCFDFB3FF8F2BCFCB73BBEE6EE7DE071F7FFCFC749CA9A0BD0F58D002603463D35AB6D0C01506D68C31DF3B9FA27F9EFE71A2A4E66C6EFF9BB8E57A9224057FAF73DF85DF7C75F7EC8BDF8E259F7CAAB6FED79FAF22BFFCF3DFEDD53EE0F';
wwv_flow_imp.g_varchar2_table(112) := 'FED357DDFD0F7E6F6FFB9095AE6F046832E090F6F33C16AB62134000C4265A707B3E57FF5CF95F0C30C9FF228B986BA5890025FFFFF1C727DD63DF79B613C3B7BFF343F77FEFFB7667BDAE0A1A05E8AAC3B701BA08B11F01C0393027E07BF53FAF3CC29F';
wwv_flow_imp.g_varchar2_table(113) := 'D0E4CAB0FF084119B18B9244C003279F70675E7AC59BCE77FFFC7977FF437FEE5D7F55C5CEDB0095CD0358C581EDFD092000FAB3ABEAC8AEABFFEBFFEE3137D6D53FC9BFAA53ABB733258880F3E7CF395DD5873AF9EDC79F713F7EE1D5D0C3F6D5FFF0F1';
wwv_flow_imp.g_varchar2_table(114) := 'ABF7BDE70D044209BC3FF400EAD747C0E7EAFFDABFFDA1511C27F98F82B9984E7217015FFFC6D3BD593E77EAC5DEC7EAC0AE6F03D43511501E5362134000C4265A617BBAFA3F76EC9AE49E91FC93232EB2839C45C08B7FD9FF2A7EC8B1450612A3B32380';
wwv_flow_imp.g_varchar2_table(115) := '00C82E24E31BD435FC7FE8F04F25378AE49F1C71D11DE42802DE7BEF3DA719FE7DC1BEFBEE56DF43BD8EABE99B005E0E53299800022018595D07F8CC14FEC475C7933A4DF24F8AB79AC6731301EF7BDFFB06B17D6D23CE73010619C1C1A60920004C87DF';
wwv_flow_imp.g_varchar2_table(116) := 'B9AE278669F8FFFD1F389C94D283271FF36E9FD9FEDEA8AAAC989B083876EC6FF5E67CD38DD7F63ED6E7C0C3971CF1A956401D4C4C450001908A6C45ED7EE0039724F3E6E9674E7BB74DF2F7465575C59C44C0DF39DE7F6ECCA5975E56759C702E7F0208';
wwv_flow_imp.g_varchar2_table(117) := '80FC6394D4C2AE99C2D75C733469FF2FFDD54B5EED93FCBD3099A9948B08B8FEBA8FF4667EE2961B7B1F6BE9407C4D470001908E6D152D5F73D5E593FB41F29F3C04591A908308F8998F5CED7EF1173E11CCE7977EF14677E8F0B05B6BA75F7839B85F0E';
wwv_flow_imp.g_varchar2_table(118) := '80409B0002A04DC3E0FAD433850F1DBE742D7592FF5A3CE677E620026EFB959F733FFFE98F7BC7E2E69FBFDEDDFACB3779D7EF5BF1D0A1F5FFB7FAB63BEE71F49692000220255DDAEE24F00F7E69F53028C9BF131F15B609E42002FED16DBFE03E73F30D';
wwv_flow_imp.g_varchar2_table(119) := 'DBD6ACFFF79BBFF119F76BB7FEFDF5953CF73EFAD80F3C6B520D02CB092000967361EB3681A357A69FA4A409869FFB27BFEC6EBAF17AA7FE548E1DBBCA91FCB703C03F6F023988805F3DF1B3EE77FFF56FCE6F09FCBD4F7DD8BDEF7DEF77D75CF5D3EEDA';
wwv_flow_imp.g_varchar2_table(120) := '0F5D39DFF66FFFCDE7DC276FF81937D6EBC86569E7EF8CE1077DA425800048CB97D63D084804E877066EFB95CF3A9513B77CDA5D7D74BCB907A1CF21985D71DC1D3ECC57AC5C66AF1C44C02597FCD4F639FC73EE37FEF12DEEDFFDEE3F73FFF25FFCBAFB';
wwv_flow_imp.g_varchar2_table(121) := '9DDFFE87F36D870E1D8A464C3F4014AD311A324B00016036F47E8EA77E5A999F15E96A91FCD3B19DA2E51C44C0187E770DFF1FF9E095639891B80F9A4F4D0001909A70E6EDAF7B58C8C6EB6F676EFD30F348FEC3F8E57A74ED2280ABFF5CCFBCF2EC4200';
wwv_flow_imp.g_varchar2_table(122) := '9417332C8E4080E41F0162C64DD42C02BAAEFE15961AEEFFCB0F4A5A020880B47C8B6FFD9557DF28DE87450748FE8B44EA7C5FA308F0B9FA67F8BFCEF3398557088014540B6AD3E7BBC2EFBE7BA1208FD69B4AF25FCFA7B6BD35898053CF9F7576AEFE6B';
wwv_flow_imp.g_varchar2_table(123) := '3B13F3F4070190675C46B3EA50C70F863CFBA3B36EEBC2B9D1EC49D911C93F25DD7CDBAE4504F83CF98FABFF7CCFC31C2D4300E41895116DEAFA3A5B2D130149FE239E54197655BA08D0D0BFA5ABFF0C4FA12A4D42005419D630A7D67D13402D691E40C9';
wwv_flow_imp.g_varchar2_table(124) := 'B70148FE8A22A55411E09DFCF9EA1F27792001044020B01AAB5FDAF1C151F26D00927F8D676C7F9F4A1301BEC95F44EA99F92F6F28985AF8EE00000CA249444154631040008C41B9F03E741BA0C45100927FE1275E22F34345C01D77DE9FC892F5CD0625';
wwv_flow_imp.g_varchar2_table(125) := 'FF0E11BFBE27F65A258000B01AF996DF9A07D0751BA0B45100927F2BC0AC1E20102202CEBCF49AFBD2ED7739CDC23FD050820DEA47A2C3E79EBFBAD7C4BF9AAEFEE513651C020880713867DF4BD76D8092460148FED99F6E591818220264F0DDF79C74BA';
wwv_flow_imp.g_varchar2_table(126) := '2AD77AAAA2C4AF7E243A7CFA20F9FB50A2CE2A02088055648C6DF71D0538BFF966D66448FE5987273BE3424580AECA351A105B08A83DB5EB9BF80552A376F55DF9CB33CA5804100063912EA01F9F5180674F9D75E737F37C3A20C9BF80932C4313434580';
wwv_flow_imp.g_varchar2_table(127) := '5C680B010DD96B5B68D171BAE257E2577B21C72BF9CBEE9063A80B8145020880452286DFFB8D02BCEC7EF0C317DDD685BC7E2888E46FF8C48DE0BA92A986D3439B52E2D690BD92B892B9AEE45594DC9715ED533DD5D7712157FC8D6D3527FFC64796E310';
wwv_flow_imp.g_varchar2_table(128) := '40008CC3B9985EBA4601E4C8B33F7AD9FDD5D957B21101247F458532948086D3FB8880A65F257309021525F76545FB54AF39267429FB2456428FA33E04961140002CA362789BCF2880F07CEBF153EEFB4FFF687211F0F2CBAFB8074F3E2693BCCAEC8AE3';
wwv_flow_imp.g_varchar2_table(129) := '4E3E3A5E10584260A80858D264B44D4AFEB22F5A83D9358441631340008C4DBC80FE7485A161C62E533512201130D59C80A79F39ED4E3EF24497997BFB67247FC7AB9B8092EC4CE74AC7EF64B8915EFABF38DBB64776395E10884800011011664D4DF9DC';
wwv_flow_imp.g_varchar2_table(130) := '0A90BF12019A13F0F64FC6BB25A0C7123FF9D40FDD934F3D2B13BCCA6CFB03942B7FC7CB9380CE1509615D757B1E92A49AFA971DB227490719358A29E31340008CCFBC881EF581A30F1F1F632502FEF4DE27F66E09A49C2078E6A533EEA1AF7FC73DFDCC';
wwv_flow_imp.g_varchar2_table(131) := '0B3EA6CDEBCC48FE8E573F02BAEA3E7ACD75CEF7FF42BF5E0E1EC555FF41266C894F0001109F69352DEAC32FE4834F4240B70454240274A51E0B86EEF5DFFFD037DD23DF7ADAE9A144BEEDCE48FE8ED77002FABF905A0828E9ABCCB6CF597B57FD8ED704';
wwv_flow_imp.g_varchar2_table(132) := '04100013402FA94B7DF0858A804608FCC593CFB8E6D680044188DF120F2ABAE257E2D7BDFE90C4AFBE66DB1FA41AC970BC20108980FE3F4808CCB6CF2DFDBF50C276035E3A5E65B6DD9E92BE0AE7ACE335120104C048A04BEE461F7AFAB00BF1412240A5';
wwv_flow_imp.g_varchar2_table(133) := 'B935A05181175E787EFE10214D1A9420582CDAAE84AFA261FE7BBEF270F0157F63E36CFB03950F52C72B11019D5BFA7FA1842D41A0FF1F4D51426F1799D07EAF7AB3EDF353C7E97815B5E70CBF707D1A02088069B817D7AB3EECF4C1D5C7700901157D75';
wwv_flow_imp.g_varchar2_table(134) := 'F0AB5F7BDCA9FCAFFFF34DF7F037FE62AFE8BDB66B885F25F46ABFB14B1FB4B3ED0F573E501DAF1109CCFF7F5C76D469A984DE2EED44AFEDAAC3F9396270E86A250104C04A34EC5824A00FAED9767275915E4AF24D89D1A4048A3E60F9708D4193362030';
wwv_flow_imp.g_varchar2_table(135) := '1601FA998A0002602AF285F6ABE4AA2B1A25DB9C5C986D0B130914C70B0210800004BC082000BC3051699180926D0E224036489048982CDAC87B0840207F0258381D0104C074EC8BEF592240C95749786C679A7BFDB261ECBEE90F021080400D04100035';
wwv_flow_imp.g_varchar2_table(136) := '4471621F94841B21905A0C34899F7BFD13079DEE211085008D4C4900013025FDCAFA96105069C48092F55017D586CA6CFB1EBFDA25F13B5E10800004A210400044C148238B04240494ACE7497B3B796B644045C95C65B1BEDE6BBB8AEACDB68F9997CB8F';
wwv_flow_imp.g_varchar2_table(137) := '3BB5C33D7EC70B02D511C0A169092000A6E56FA277256F0902152573150983C5A2ED2AAAA763544C00C24908400002131040004C009D2E21000108400002531340004C1D01FA870004200001084C400001300174BA84000420609D00FE4F4F0001307D0C';
wwv_flow_imp.g_varchar2_table(138) := 'B000021080000420303A0104C0E8C8E910021080807502F89F030104400E51C006084000021080C0C80410002303A73B08400002D609E07F1E04100079C4012B20000108400002A31240008C8A9BCE20000108582780FFB9104000E41209EC8000042000';
wwv_flow_imp.g_varchar2_table(139) := '01088C48000130226CBA82000420609D00FEE7430001904F2CB004021080000420301A0104C068A8E908021080807502F89F130104404ED1C016084000021080C0480410002381A61B08400002D609E07F5E04100079C5036B20000108400002A3104000';
wwv_flow_imp.g_varchar2_table(140) := '8C82994E20000108582780FFB9114000E41611EC810004200001088C400001300264BA80000420609D00FEE7470001905F4CB008021080000420909C00022039623A80000420609D00FEE7480001906354B009021080000420909800022031609A870004';
wwv_flow_imp.g_varchar2_table(141) := '20609D00FEE749000190675CB00A0210800004209094000220295E1A87000420609D00FEE74A0001906B64B00B0210800004209090000220215C9A86000420609D00FEE74B0001906F6CB00C021080000420908C000220195A1A86000420609D00FEE74C';
wwv_flow_imp.g_varchar2_table(142) := '0001907374B00D021080000420908800022011589A85000420609D00FEE74D000190777CB00E021080000420908400022009561A85000420609D00FEE74E0001907B84B00F021080000420908000022001549A84000420609D00FEE74F0001907F8CB010';
wwv_flow_imp.g_varchar2_table(143) := '021080000420109D0002203A521A84000420609D00FE97400001504294B011021080000420109900022032509A83000420609D00FE9741000150469CB01202108000042010950002202A4E1A83000420609D00FE97420001504AA4B01302108000042010';
wwv_flow_imp.g_varchar2_table(144) := '91000220224C9A82000420609D00FE97430001504EACB014021080000420108D0002201A4A1A82000420609D00FE974400015052B4B015021080000420108900022012489A81000420609D00FE974500015056BCB01602108000042010850002200A461A';
wwv_flow_imp.g_varchar2_table(145) := '81000420609D00FE97460001505AC4B017021080000420108100022002449A80000420609D00FE97470001505ECCB018021080000420309800026030421A80000420609D00FE974800015062D4B019021080000420309000026020400E87000420609D00';
wwv_flow_imp.g_varchar2_table(146) := 'FE974900015066DCB01A0210800004203088000260103E0E86000420609D00FE974A0001506AE4B01B0210800004203080000260003C0E85000420609D00FE974B0001506EECB01C021080000420D09B0002A0373A0E84000420609D00FE974C00015072';
wwv_flow_imp.g_varchar2_table(147) := 'F4B01D021080000420D0930002A027380E83000420609D00FE974D00015076FCB01E021080000420D08B0002A017360E82000420609D00FE974E0001507A04B11F021080000420D0830002A007340E81000420609D00FE974F0001507E0CF10002108000';
wwv_flow_imp.g_varchar2_table(148) := '0420104C0001108C8C0320000108582780FF35104000D410457C80000420000108041240000402A33A04200001EB04F0BF0E0208803AE288171080000420008120020880205C5486000420609D00FED7420001504B24F103021080000420104000011000';
wwv_flow_imp.g_varchar2_table(149) := '8BAA10800004AC13C0FF7A082000EA89259E40000210800004BC092000BC515111021080807502F85F130104404DD1C41708400002108080270104802728AA41000210B04E00FFEB228000A82B9E7803010840000210F0228000F0C2442508400002D609';
wwv_flow_imp.g_varchar2_table(150) := 'E07F6D041000B545147F200001084000021E0410001E90A802010840C03A01FCAF8F0002A0BE98E211042000010840A0930002A013111520000108582780FF35124000D418557C82000420000108741040007400623704200001EB04F0BF4E0208803AE3';
wwv_flow_imp.g_varchar2_table(151) := '8A5710800004200081B50410006BF1B013021080807502F85F2B010440AD91C52F084000021080C01A0208803570D805010840C03A01FCAF970002A0DED8E21904200001084060250104C04A34EC80000420609D00FED74C0001507374F10D0210800004';
wwv_flow_imp.g_varchar2_table(152) := '20B08200026005183643000210B04E00FFEB268000A83BBE7807010840000210584A0001B0140B1B21000108582780FFB5134000D41E61FC830004200001082C2180005802854D10800004AC13C0FFFA092000EA8F311E420002108000040E1040001C40';
wwv_flow_imp.g_varchar2_table(153) := 'C20608400002D609E0BF050208000B51C647084000021080C0020104C00210DE42000210B04E00FF6D104000D888335E42000210800004F6114000ECC3C11B08400002D609E0BF150208002B91C64F084000021080408B0002A005835508400002D609E0';
wwv_flow_imp.g_varchar2_table(154) := 'BF1D0208003BB1C653084000021080C01E0104C01E0A5620000108582780FF960820002C451B5F21000108400002BB041000BB205840000210B04E00FF6D114000D88A37DE42000210800004E6041000730CFC81000420609D00FE5B238000B01671FC85';
wwv_flow_imp.g_varchar2_table(155) := '0004200001086C1340006C43E01F04200001EB04F0DF1E010480BD98E331042000010840C02100380920000108982700008B04100016A38ECF1080000420609E0002C0FC2900000840C03A01FCB74900016033EE780D0108400002C60920008C9F00B80F';
wwv_flow_imp.g_varchar2_table(156) := '0108582780FF56092000AC461EBF2100010840C034010480E9F0E33C0420609D00FEDB258000B01B7B3C870004200001C304100086838FEB1080807502F86F990002C072F4F11D0210800004CC124000980D3D8E430002D609E0BF6D027F030000FFFF5D';
wwv_flow_imp.g_varchar2_table(157) := '3B894F000000064944415403002E652AA5714421E70000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(19418606744897545985)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(19418608802516545988)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:3yhrn6vMomFS9lJSiUELavVJBvfPg1Nm_2g2zEGMqLs'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/contribution_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(19418609028505545988)
,p_name=>'Contribution Rights'
,p_static_id=>'contribution-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator,Contributor',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not a Contributor'
,p_version_scn=>'SH256:ciFz4rcxddalYIUr3Jinzh7tWbPXCTrEEDvj0GvJb6Y'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/reader_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(19418608951612545988)
,p_name=>'Reader Rights'
,p_static_id=>'reader-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if nvl(apex_app_setting.get_value(',
    '    p_name => ''ACCESS_CONTROL_SCOPE''),''x'') = ''ALL_USERS'' then',
    '    -- allow user not in the ACL to access the application',
    '    return true;',
    'else',
    '    -- require user to have at least one role',
    '    return apex_acl.has_user_any_roles (',
    '        p_application_id => :APP_ID, ',
    '        p_user_name      => :APP_USER);',
    'end if;')))).to_clob
,p_error_message=>'You are not authorized to view this application, either because you have not been granted access, or your account has been locked. Please contact the application administrator.'
,p_version_scn=>'SH256:rraFlo6EMInHtSUuxfoZXPob0ulO3Y_yKNkQ5x_t8NI'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/app_access_control/administrator
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(19418608405886545986)
,p_static_id=>'ADMINISTRATOR'
,p_name=>'Administrator'
,p_description=>'Role assigned to application administrators.'
,p_version_scn=>'SH256:dheqzA6FvJpxO1XvRjEkdmp8Sopp4a5_9FwX9SJ6d2A'
);
end;
/
prompt --application/shared_components/security/app_access_control/contributor
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(19418608644259545987)
,p_static_id=>'CONTRIBUTOR'
,p_name=>'Contributor'
,p_description=>'Role assigned to application contributors.'
,p_version_scn=>'SH256:E1I9yvnWl7TTVCZZdLycGZM5J4upKtPrWG-og_uLylc'
);
end;
/
prompt --application/shared_components/security/app_access_control/reader
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(19418608755465545987)
,p_static_id=>'READER'
,p_name=>'Reader'
,p_description=>'Role assigned to application readers.'
,p_version_scn=>'SH256:vmP-ozbK0YK2PWJBw-FIve6SxhPxsqFi7yI6JPE-efc'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(19418609983207545990)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>'SH256:wtFSXAJO6ZfBIDZaLT-NWeHYfr8jXR6d7K_DuhjTxbQ'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/access_roles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19419429339398550918)
,p_lov_name=>'ACCESS_ROLES'
,p_static_id=>'access-roles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select role_name d, role_id r',
'from APEX_APPL_ACL_ROLES where application_id = :APP_ID ',
'order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:hw1yHwou0QVtzlsCnrLSXndSn95AkdZHJv9ZCO7rHeg'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19419331513101550607)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(19419331513101550607)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(19419332213384550609)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(19419331852761550608)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/email_username_format
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19419436554497550928)
,p_lov_name=>'EMAIL_USERNAME_FORMAT'
,p_static_id=>'email-username-format'
,p_lov_query=>'.'||wwv_flow_imp.id(19419436554497550928)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:og77UyB456nZ1KlCr4DAkFaNaKZm9jBHGC16mBmSJsk'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(19419436851296550928)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Email Addresses'
,p_lov_return_value=>'EMAIL'
,p_static_id=>'email'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pnr_departments_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19418854802778546229)
,p_lov_name=>'PNR_DEPARTMENTS.NAME'
,p_static_id=>'pnr-departments-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PNR_DEPARTMENTS'
,p_return_column_name=>'DEPT_ID'
,p_display_column_name=>'NAME'
,p_default_sort_column_name=>'NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:B3iNpcDMQpqYmDakAFScp9PqH8rQ60GIMllsZPaThJU'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pnr_designations_title
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19418855588422546231)
,p_lov_name=>'PNR_DESIGNATIONS.TITLE'
,p_static_id=>'pnr-designations-title'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PNR_DESIGNATIONS'
,p_return_column_name=>'DESIGNATION_ID'
,p_display_column_name=>'TITLE'
,p_default_sort_column_name=>'TITLE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:jfKWgwaU3lLYdZOr4TEIKvswEtxxC9ytVNY3JpMqB0I'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pnr_employees_employee_code
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19418856915576546233)
,p_lov_name=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_static_id=>'pnr-employees-employee-code'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PNR_EMPLOYEES'
,p_return_column_name=>'EMPLOYEE_ID'
,p_display_column_name=>'EMPLOYEE_CODE'
,p_default_sort_column_name=>'EMPLOYEE_CODE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:FMKvmXMej9ipRi-w2ErO0dwIWmnc5Vwr0uXvMq7zB1k'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pnr_leave_types_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19418932464760548354)
,p_lov_name=>'PNR_LEAVE_TYPES.NAME'
,p_static_id=>'pnr-leave-types-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PNR_LEAVE_TYPES'
,p_return_column_name=>'LEAVE_TYPE_ID'
,p_display_column_name=>'NAME'
,p_default_sort_column_name=>'NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:LnR37V54_VKKMhXAWZDcof1trqTtJGkJXLpI6L9llq8'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/pnr_locations_city
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19418856295184546232)
,p_lov_name=>'PNR_LOCATIONS.CITY'
,p_static_id=>'pnr-locations-city'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PNR_LOCATIONS'
,p_return_column_name=>'LOCATION_ID'
,p_display_column_name=>'CITY'
,p_default_sort_column_name=>'CITY'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:9Ixe0elF_CwefvBBWbEq-ex01_A9SUaNaQkBEsAvUhs'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/timeframe_4_weeks
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19419348136279550651)
,p_lov_name=>'TIMEFRAME (4 WEEKS)'
,p_static_id=>'timeframe-4-weeks'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select disp,',
'       val as seconds',
'  from table( apex_util.get_timeframe_lov_data )',
' order by insert_order'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SECONDS'
,p_display_column_name=>'DISP'
,p_version_scn=>'SH256:MHjq8a1C6UKgUTdUiXoLyw_rytnwJPhwCeLln9D4WW8'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/view_as_report_chart
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(19419396409065550825)
,p_lov_name=>'VIEW_AS_REPORT_CHART'
,p_static_id=>'view-as-report-chart'
,p_lov_query=>'.'||wwv_flow_imp.id(19419396409065550825)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:-NiiYPWYjIc3Pc-aCWde6UlxvjCf8ukbfArqZU7onD4'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(19419397179574550826)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Add Chart Page'
,p_lov_return_value=>'CHART'
,p_static_id=>'chart'
,p_lov_template=>'<span class="fa fa-pie-chart" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(19419396770638550826)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Add Report Page'
,p_lov_return_value=>'REPORT'
,p_static_id=>'report'
,p_lov_template=>'<span class="fa fa-table" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(19418610202607545991)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(19418603053093545974)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19419449596826550956)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19419025511548550241)
,p_short_name=>'Approvals'
,p_static_id=>'approvals'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145709Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418920821972547534)
,p_short_name=>'Attendance'
,p_static_id=>'attendance'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19419232993323550460)
,p_short_name=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418905520930547473)
,p_short_name=>'Departments'
,p_static_id=>'departments'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418878415989546628)
,p_short_name=>'Employees'
,p_static_id=>'employees'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418603233949545974)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418953414595548396)
,p_short_name=>'Leave Requests'
,p_static_id=>'leave-requests'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19419016545301549979)
,p_short_name=>'Payroll'
,p_static_id=>'payroll'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19418979432834549182)
,p_short_name=>'Projects'
,p_static_id=>'projects'
,p_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>9
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(19418603995983545976)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>wwv_flow_imp.id(19459617316790558079)
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>2461376174507
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:z7TrC9rFDAzW1dHlXXXzulwhyifMzoIbgOEJqrrW060'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201174509Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(19459617316790558079)
,p_theme_id=>42
,p_name=>'PNR_Navy'
,p_static_id=>'pnr-navy'
,p_css_file_urls=>'#APEX_FILES#libraries/oracle-fonts/oraclesans-apex#MIN#.css?v=#APEX_VERSION#'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Iris.less'
,p_theme_roller_config=>'{"classes":[],"vars":{"@g_Link-Base":"#315f9e","@g_Color-Palette-2":"#17835c","@g_Color-Palette-2-FG":"#ffffff","@g_Color-Palette-3":"#ffffff","@g_Color-Palette-3-FG":"#000000","@g_Color-Palette-1":"#14263f","@g_Color-Palette-1-FG":"#ffffff"},"custom'
||'CSS":"body, .t-Body, .t-Body-main { background-color: #F3F6FB !important; }\n.t-Header, .t-Header-branding { background: #14263F !important; color: #FFFFFF !important; }\n.t-Body-nav, .t-TreeNav { background-color: #0E1A2B !important; }\n.t-TreeNav .'
||'a-TreeView-node--topLevel.is-selected > .a-TreeView-content,\n.t-TreeNav .a-TreeView-node--topLevel:hover > .a-TreeView-content { background-color: #315F9E !important; color: #FFFFFF !important; }\n.t-Button--hot, .t-Button--primary { background-colo'
||'r: #315F9E !important; border-color: #315F9E !important; }","useCustomLess":"N"}'
,p_theme_roller_output_file_url=>'#THEME_DB_FILES#19459617316790558079.css'
,p_theme_roller_read_only=>false
,p_created_on=>wwv_flow_imp.dz('20261201174507Z')
,p_updated_on=>wwv_flow_imp.dz('20261201174507Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2F2A210D0A20436F707972696768742028632920323032352C204F7261636C6520616E642F6F722069747320616666696C69617465732E0D0A202A2F0D0A3A726F6F74207B0D0A20202D2D612D626173652D666F6E742D66616D696C793A20274F726163';
wwv_flow_imp.g_varchar2_table(2) := '6C652053616E73272C202D6170706C652D73797374656D2C20426C696E6B4D616353797374656D466F6E742C20275365676F65205549272C20526F626F746F2C204F787967656E2C205562756E74752C2043616E746172656C6C2C202746697261205361';
wwv_flow_imp.g_varchar2_table(3) := '6E73272C202744726F69642053616E73272C202748656C766574696361204E657565272C2073616E732D73657269663B0D0A20202D2D612D626173652D666F6E742D66616D696C792D73657269663A2047656F726769612C2054696D65732C202754696D';
wwv_flow_imp.g_varchar2_table(4) := '6573204E657720526F6D616E272C2073657269663B0D0A20202D2D612D626173652D666F6E742D66616D696C792D6D6F6E6F3A2053464D6F6E6F2D526567756C61722C204D656E6C6F2C204D6F6E61636F2C20436F6E736F6C61732C20274C6962657261';
wwv_flow_imp.g_varchar2_table(5) := '74696F6E204D6F6E6F272C2027436F7572696572204E6577272C206D6F6E6F73706163653B0D0A20202D2D612D626173652D666F6E742D7765696768742D73656D69626F6C643A203630303B0D0A20202D2D612D69636F6E2D73697A653A203172656D3B';
wwv_flow_imp.g_varchar2_table(6) := '0D0A20202D2D612D627574746F6E2D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D627574746F6E2D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D627574746F6E2D70616464696E672D783A20302E';
wwv_flow_imp.g_varchar2_table(7) := '373572656D3B0D0A20202D2D612D627574746F6E2D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D627574746F6E2D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D627574746F6E2D6761702D783A20302E323572';
wwv_flow_imp.g_varchar2_table(8) := '656D3B0D0A20202D2D612D627574746F6E2D69636F6E2D73706163696E673A20302E33373572656D3B0D0A20202D2D612D627574746F6E2D69636F6E2D73697A653A203172656D3B0D0A20202D2D612D63762D677269642D6761703A203172656D3B0D0A';
wwv_flow_imp.g_varchar2_table(9) := '20202D2D612D63762D6974656D2D77696474683A20323072656D3B0D0A20202D2D612D63762D626F726465722D7261646975733A20302E323572656D3B0D0A20202D2D612D63762D736861646F773A20766172282D2D75742D736861646F772D736D293B';
wwv_flow_imp.g_varchar2_table(10) := '0D0A20202D2D612D63762D6865616465722D70616464696E672D793A203172656D3B0D0A20202D2D612D63762D6865616465722D70616464696E672D783A203172656D3B0D0A20202D2D612D63762D6865616465722D6974656D2D73706163696E672D78';
wwv_flow_imp.g_varchar2_table(11) := '3A20302E373572656D3B0D0A20202D2D612D63762D69636F6E2D73697A653A203172656D3B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E65722D73697A653A203272656D3B0D0A20202D2D612D63762D69636F6E2D70616464696E673A2030';
wwv_flow_imp.g_varchar2_table(12) := '2E3572656D3B0D0A20202D2D612D63762D69636F6E2D7370616365723A2063616C6328766172282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A652C203172656D29202B20766172282D2D612D63762D6865616465722D6974656D2D7370';
wwv_flow_imp.g_varchar2_table(13) := '6163696E672D782C20302E373572656D29293B0D0A20202D2D612D63762D696E697469616C732D73697A653A203272656D3B0D0A20202D2D612D63762D696E697469616C732D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D6376';
wwv_flow_imp.g_varchar2_table(14) := '2D7469746C652D666F6E742D73697A653A203172656D3B0D0A20202D2D612D63762D7469746C652D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D63762D7375627469746C652D666F6E742D73697A653A20302E373572656D3B';
wwv_flow_imp.g_varchar2_table(15) := '0D0A20202D2D612D63762D7375627469746C652D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D63762D62616467652D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D63762D62616467652D6261636B67726F756E';
wwv_flow_imp.g_varchar2_table(16) := '642D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D63762D62616467652D626F726465722D7261646975733A20766172282D2D75742D62616467652D626F726465722D726164697573293B0D0A20202D2D612D6376';
wwv_flow_imp.g_varchar2_table(17) := '2D62616467652D70616464696E673A20302E323572656D20302E33373572656D3B0D0A20202D2D612D63762D626F64792D70616464696E672D783A203172656D3B0D0A20202D2D612D63762D626F64792D70616464696E672D793A203172656D3B0D0A20';
wwv_flow_imp.g_varchar2_table(18) := '202D2D612D63762D6D61696E636F6E74656E742D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D63762D6D61696E636F6E74656E742D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D63762D737562636F';
wwv_flow_imp.g_varchar2_table(19) := '6E74656E742D666F6E742D73697A653A20302E3638373572656D3B0D0A20202D2D612D63762D737562636F6E74656E742D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D63762D616374696F6E732D70616464696E672D793A20317265';
wwv_flow_imp.g_varchar2_table(20) := '6D3B0D0A20202D2D612D63762D616374696F6E732D70616464696E672D783A203172656D3B0D0A20202D2D612D636865636B626F782D73697A653A203172656D3B0D0A20202D2D612D636865636B626F782D6C6162656C2D666F6E742D73697A653A2030';
wwv_flow_imp.g_varchar2_table(21) := '2E373572656D3B0D0A20202D2D612D636865636B626F782D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D636865636B626F782D69636F6E2D73697A653A20302E373572656D3B0D0A20202D2D612D636865636B626F78';
wwv_flow_imp.g_varchar2_table(22) := '2D696E64657465726D696E6174652D77696474683A20302E36323572656D3B0D0A20202D2D612D636865636B626F782D696E64657465726D696E6174652D6865696768743A20302E31323572656D3B0D0A20202D2D612D636865636B626F782D6C616265';
wwv_flow_imp.g_varchar2_table(23) := '6C2D73706163696E672D793A20302E31323572656D3B0D0A20202D2D612D636865636B626F782D6C6162656C2D73706163696E672D783A20302E33373572656D3B0D0A20202D2D612D636F6D626F2D626F782D70616464696E672D793A20302E32357265';
wwv_flow_imp.g_varchar2_table(24) := '6D3B0D0A20202D2D612D636F6D626F2D626F782D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D636F6D626F626F782D636869702D6C696E652D6865696768743A20302E373572656D3B0D0A20202D2D612D6465762D746F6F6C626172';
wwv_flow_imp.g_varchar2_table(25) := '2D6261636B67726F756E642D636F6C6F723A20233636363B0D0A20202D2D612D6465762D746F6F6C6261722D6261636B64726F702D66696C7465723A206E6F6E653B0D0A20202D2D612D646174657069636B65722D6261636B67726F756E642D636F6C6F';
wwv_flow_imp.g_varchar2_table(26) := '723A20766172282D2D75742D636F6D706F6E656E742D746F6F6C6261722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D626F726465722D7261646975733A20766172282D2D75742D626F726465722D7261';
wwv_flow_imp.g_varchar2_table(27) := '64697573293B0D0A20202D2D612D646174657069636B65722D6865616465722D6261636B67726F756E642D636F6C6F723A20236639663966393B0D0A20202D2D612D646174657069636B65722D6865616465722D626F726465722D636F6C6F723A207472';
wwv_flow_imp.g_varchar2_table(28) := '616E73706172656E743B0D0A20202D2D612D646174657069636B65722D6D6F6E74687069636B65722D73656C6563742D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D646174657069636B65722D6D6F6E';
wwv_flow_imp.g_varchar2_table(29) := '74687069636B65722D73656C6563742D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D646174657069636B65722D6D6F6E74687069636B65722D73656C6563742D666F6E742D73697A653A203172656D3B0D0A2020';
wwv_flow_imp.g_varchar2_table(30) := '2D2D612D646174657069636B65722D6D6F6E74687069636B65722D73656C6563742D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D73656D69626F6C642C20353030293B0D0A20202D2D612D6461746570';
wwv_flow_imp.g_varchar2_table(31) := '69636B65722D63616C656E646172732D73706163696E673A203070783B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B6772';
wwv_flow_imp.g_varchar2_table(32) := '6F756E642D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D7469746C652D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D7469746C652D7061';
wwv_flow_imp.g_varchar2_table(33) := '6464696E672D793A20302E3572656D3B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D7469746C652D6261636B67726F756E642D636F6C6F723A20236639663966393B0D0A20202D2D612D646174657069636B65722D63616C656E';
wwv_flow_imp.g_varchar2_table(34) := '6461722D6865616465722D70616464696E672D783A20766172282D2D612D646174657069636B65722D63616C656E6461722D6461792D73706163696E67293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6865616465722D6261';
wwv_flow_imp.g_varchar2_table(35) := '636B67726F756E642D636F6C6F723A20236639663966393B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6865616465722D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D75746564';
wwv_flow_imp.g_varchar2_table(36) := '2D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D73706163696E673A20302E323572656D3B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D666F6E742D73697A653A20';
wwv_flow_imp.g_varchar2_table(37) := '302E38373572656D3B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D626F726465722D77696474683A203170783B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D626F726465722D7261';
wwv_flow_imp.g_varchar2_table(38) := '646975733A203530253B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D';
wwv_flow_imp.g_varchar2_table(39) := '0A20202D2D612D646174657069636B65722D63616C656E6461722D6461792D73656C65637465642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D70616C657474652D7072696D617279293B0D0A20202D2D612D646174657069636B65';
wwv_flow_imp.g_varchar2_table(40) := '722D63616C656E6461722D6461792D73656C65637465642D746578742D636F6C6F723A20766172282D2D612D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D6461';
wwv_flow_imp.g_varchar2_table(41) := '792D73656C65637465642D626F726465722D636F6C6F723A20766172282D2D612D70616C657474652D7072696D617279293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D7765656B2D6261636B67726F756E642D636F6C6F723A';
wwv_flow_imp.g_varchar2_table(42) := '20766172282D2D75742D636F6D706F6E656E742D746F6F6C6261722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D63616C656E6461722D7765656B2D746578742D636F6C6F723A20766172282D2D75742D';
wwv_flow_imp.g_varchar2_table(43) := '636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D666F6F7465722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E';
wwv_flow_imp.g_varchar2_table(44) := '642D636F6C6F72293B0D0A20202D2D612D646174657069636B65722D74696D657069636B65722D73656C6563742D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D646174657069636B65722D74696D6570';
wwv_flow_imp.g_varchar2_table(45) := '69636B65722D73656C6563742D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D646174657069636B65722D74696D657069636B65722D73656C6563742D666F6E742D73697A653A20302E38373572656D3B0D0A2020';
wwv_flow_imp.g_varchar2_table(46) := '2D2D612D66732D636F6E74726F6C2D736570657261746F722D626F726465722D77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D77696474682C20317078293B0D0A20202D2D612D66732D636F6E74726F6C2D73657065';
wwv_flow_imp.g_varchar2_table(47) := '7261746F722D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D66732D636F6E74726F6C2D6865616465722D70616464696E672D793A20302E373572656D3B0D0A';
wwv_flow_imp.g_varchar2_table(48) := '20202D2D612D66732D636F6E74726F6C2D6865616465722D70616464696E672D783A20302E373572656D3B0D0A20202D2D612D66732D636F6E74726F6C2D6865616465722D666F6E742D73697A653A203172656D3B0D0A20202D2D612D66732D636F6E74';
wwv_flow_imp.g_varchar2_table(49) := '726F6C2D6865616465722D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D66732D636F6E74726F6C2D626F64792D70616464696E672D793A20302E373572656D3B0D0A20202D2D612D66732D636F6E74726F6C2D626F64792D70';
wwv_flow_imp.g_varchar2_table(50) := '616464696E672D783A20302E373572656D3B0D0A20202D2D612D66732D636F6E74726F6C2D616374696F6E732D70616464696E672D793A20302E373572656D3B0D0A20202D2D612D66732D636F6E74726F6C2D616374696F6E732D70616464696E672D78';
wwv_flow_imp.g_varchar2_table(51) := '3A203072656D3B0D0A20202D2D612D66732D636F6E74726F6C2D6974656D2D73706163696E673A20302E373572656D3B0D0A20202D2D612D66732D66696C7465722D67726F75702D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F';
wwv_flow_imp.g_varchar2_table(52) := '6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D66732D66696C7465722D67726F75702D626F726465722D77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D77696474682C20317078293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(53) := '2D612D66732D66696C7465722D67726F75702D6C6162656C2D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D66732D6974656D2D7375622D67726F75702D';
wwv_flow_imp.g_varchar2_table(54) := '73706163696E673A20302E3572656D3B0D0A20202D2D612D66732D63686172742D70616464696E672D793A203172656D3B0D0A20202D2D612D66732D63686172742D70616464696E672D783A203172656D3B0D0A20202D2D612D66732D63686172742D62';
wwv_flow_imp.g_varchar2_table(55) := '6F726465722D77696474683A20766172282D2D75742D726567696F6E2D626F726465722D77696474682C20766172282D2D75742D636F6D706F6E656E742D626F726465722D77696474682C2031707829293B0D0A20202D2D612D66732D63686172742D62';
wwv_flow_imp.g_varchar2_table(56) := '6F726465722D636F6C6F723A20766172282D2D75742D726567696F6E2D626F726465722D636F6C6F722C20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F7229293B0D0A20202D2D612D66732D63686172742D626F72646572';
wwv_flow_imp.g_varchar2_table(57) := '2D7261646975733A20766172282D2D75742D726567696F6E2D626F726465722D7261646975732C20766172282D2D75742D636F6D706F6E656E742D626F726465722D72616469757329293B0D0A20202D2D612D66732D63686172742D6261636B67726F75';
wwv_flow_imp.g_varchar2_table(58) := '6E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D66732D63686172742D736861646F773A20766172282D2D75742D726567696F6E2D626F782D736861646F77293B';
wwv_flow_imp.g_varchar2_table(59) := '0D0A20202D2D612D66696C6564726F702D70616464696E672D793A203172656D3B0D0A20202D2D612D66696C6564726F702D70616464696E672D783A203172656D3B0D0A20202D2D612D66696C6564726F702D626F726465722D7261646975733A20302E';
wwv_flow_imp.g_varchar2_table(60) := '31323572656D3B0D0A20202D2D612D66696C6564726F702D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D626F726465722D636F6C6F72293B0D0A20202D2D612D66696C6564726F702D746578742D636F6C6F723A';
wwv_flow_imp.g_varchar2_table(61) := '20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D66696C6564726F702D666F6375732D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F637573';
wwv_flow_imp.g_varchar2_table(62) := '2D626F726465722D636F6C6F72293B0D0A20202D2D612D66696C6564726F702D6974656D2D73706163696E673A20302E323572656D3B0D0A20202D2D612D66696C6564726F702D69636F6E2D73697A653A203272656D3B0D0A20202D2D612D66696C6564';
wwv_flow_imp.g_varchar2_table(63) := '726F702D69636F6E2D73706163696E673A20302E323572656D3B0D0A20202D2D612D66696C6564726F702D68656164696E672D666F6E742D73697A653A20312E323572656D3B0D0A20202D2D612D66696C6564726F702D68656164696E672D6C696E652D';
wwv_flow_imp.g_varchar2_table(64) := '6865696768743A20312E373572656D3B0D0A20202D2D612D66696C6564726F702D68656164696E672D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D7469746C652D636F6C6F72293B0D0A20202D2D612D6669';
wwv_flow_imp.g_varchar2_table(65) := '6C6564726F702D636F756E742D62616467652D666F6E742D73697A653A20302E36323572656D3B0D0A20202D2D612D66696C6564726F702D636F756E742D62616467652D6C696E652D6865696768743A20302E38373572656D3B0D0A20202D2D612D6669';
wwv_flow_imp.g_varchar2_table(66) := '6C6564726F702D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D66696C6564726F702D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D66696C6564726F702D70726F67726573732D77696474683A20313572656D';
wwv_flow_imp.g_varchar2_table(67) := '3B0D0A20202D2D612D66696C6564726F702D70726F67726573732D6865696768743A20302E373572656D3B0D0A20202D2D612D66696C6564726F702D70726F67726573732D626F726465722D7261646975733A20302E33373572656D3B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(68) := '2D66696C6564726F702D70726F67726573732D6261722D77696474683A203372656D3B0D0A20202D2D612D6669656C642D696E7075742D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D6669656C642D696E7075742D62';
wwv_flow_imp.g_varchar2_table(69) := '6F726465722D7374796C653A20736F6C69643B0D0A20202D2D612D6669656C642D73656C6563742D6261636B67726F756E642D73697A653A203272656D203172656D3B0D0A20202D2D612D6669656C642D73656C6563742D6172726F772D70616464696E';
wwv_flow_imp.g_varchar2_table(70) := '673A203272656D3B0D0A20202D2D612D67762D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D67762D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D67762D626F726465722D636F6C6F723A20766172282D2D7574';
wwv_flow_imp.g_varchar2_table(71) := '2D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D67762D63656C6C2D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D67762D63656C6C2D70616464696E672D783A20302E3572656D3B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(72) := '612D67762D63656C6C2D6865696768743A203272656D3B0D0A20202D2D612D67762D726F772D686F7665722D6261636B67726F756E642D636F6C6F723A20236639663966393B0D0A20202D2D612D67762D696E7365727465642D6261636B67726F756E64';
wwv_flow_imp.g_varchar2_table(73) := '2D636F6C6F723A20766172282D2D612D70616C657474652D737563636573732D7368616465293B0D0A20202D2D612D67762D64656C657465642D6261636B67726F756E642D636F6C6F723A20236632663266323B0D0A20202D2D612D67762D6772616E64';
wwv_flow_imp.g_varchar2_table(74) := '746F74616C2D6261636B67726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D67762D757064617465642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D70616C657474652D696E666F2D7368616465293B0D0A20';
wwv_flow_imp.g_varchar2_table(75) := '202D2D612D67762D6865616465722D63656C6C2D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D67762D6865616465722D63656C6C2D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D67762D6865616465722D6365';
wwv_flow_imp.g_varchar2_table(76) := '6C6C2D6865696768743A20322E3572656D3B0D0A20202D2D612D67762D666F6F7465722D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D67762D666F6F7465722D70616464696E672D783A20302E373572656D3B0D0A20202D2D612D67';
wwv_flow_imp.g_varchar2_table(77) := '762D706167696E6174696F6E2D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D746578742D636F6C6F723A20766172282D2D612D62';
wwv_flow_imp.g_varchar2_table(78) := '7574746F6E2D746578742D636F6C6F72293B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D7061646469';
wwv_flow_imp.g_varchar2_table(79) := '6E672D783A20302E323572656D3B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D6761702D783A20302E323572656D3B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D686F7665722D6261636B67726F';
wwv_flow_imp.g_varchar2_table(80) := '756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D67762D706167696E6174696F6E2D627574746F6E2D686F7665722D746578742D636F6C6F723A20766172';
wwv_flow_imp.g_varchar2_table(81) := '282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D67762D6E6F646174612D6D6573736167652D70616464696E672D793A203172656D3B0D0A20202D2D612D67762D6E6F646174612D6D6573736167652D7061';
wwv_flow_imp.g_varchar2_table(82) := '6464696E672D783A203172656D3B0D0A20202D2D612D67762D6E6F646174612D6D6573736167652D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D67762D';
wwv_flow_imp.g_varchar2_table(83) := '6E6F646174612D6D6573736167652D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D67762D6E6F646174612D6D6573736167652D69636F6E2D73697A653A203272656D3B0D0A20202D2D612D67762D6E6F646174612D6D6573736167';
wwv_flow_imp.g_varchar2_table(84) := '652D69636F6E2D73706163696E673A20302E373572656D3B0D0A20202D2D612D68656C702D6469616C6F672D636F64652D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A';
wwv_flow_imp.g_varchar2_table(85) := '20202D2D612D6B622D73686F72746375742D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A20202D2D612D6B622D73686F72746375742D626F726465722D636F6C6F723A207267626128302C20302C';
wwv_flow_imp.g_varchar2_table(86) := '20302C20302E303735293B0D0A20202D2D612D6D64656469746F722D6261636B67726F756E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D6D64656469746F72';
wwv_flow_imp.g_varchar2_table(87) := '2D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D626F726465722D636F6C6F72293B0D0A20202D2D612D6D64656469746F722D626F726465722D77696474683A20766172282D2D612D6669656C642D696E7075742D';
wwv_flow_imp.g_varchar2_table(88) := '626F726465722D7769647468293B0D0A20202D2D612D6D64656469746F722D666F6375732D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D626F726465722D636F6C6F72293B0D0A20202D2D612D6D';
wwv_flow_imp.g_varchar2_table(89) := '656E756261722D6974656D2D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D6D656E756261722D6974656D2D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D6D656E756261722D6974656D2D73706C69742D69636F6E';
wwv_flow_imp.g_varchar2_table(90) := '2D73697A653A203172656D3B0D0A20202D2D612D6D656E756261722D6974656D2D73706C69742D69636F6E2D73706163696E673A20302E3572656D3B0D0A20202D2D612D6D656E752D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D6D';
wwv_flow_imp.g_varchar2_table(91) := '656E752D70616464696E672D783A203072656D3B0D0A20202D2D612D6D656E752D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D6D656E752D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D6D656E752D626F7264';
wwv_flow_imp.g_varchar2_table(92) := '65722D7261646975733A20302E323572656D3B0D0A20202D2D612D6D656E752D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D6D656E752D7365702D626F726465722D636F6C6F723A2076617228';
wwv_flow_imp.g_varchar2_table(93) := '2D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D6D656E752D7365702D73706163696E672D793A20302E323572656D3B0D0A20202D2D612D6D656E752D69636F6E2D73697A653A203172656D3B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(94) := '612D6D656E752D69636F6E2D73706163696E672D793A20302E3572656D3B0D0A20202D2D612D6D656E752D69636F6E2D73706163696E672D783A20302E3572656D3B0D0A20202D2D612D6D656E752D6974656D2D67656E657269632D70616464696E672D';
wwv_flow_imp.g_varchar2_table(95) := '793A20302E3572656D3B0D0A20202D2D612D6D656E752D6974656D2D67656E657269632D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D6D656E752D63616C6C6F75742D73697A653A20302E373572656D3B0D0A20202D2D612D6D656E';
wwv_flow_imp.g_varchar2_table(96) := '752D63616C6C6F75742D6261636B67726F756E642D636F6C6F723A20766172282D2D612D6D656E752D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D6D656E752D63616C6C6F75742D626F726465722D7261646975733A203072656D3B';
wwv_flow_imp.g_varchar2_table(97) := '0D0A20202D2D612D6D656E752D63616C6C6F75742D626F726465722D636F6C6F723A20766172282D2D612D6D656E752D626F726465722D636F6C6F72293B0D0A20202D2D612D6D656E752D63616C6C6F75742D736861646F773A20766172282D2D75742D';
wwv_flow_imp.g_varchar2_table(98) := '736861646F772D736D293B0D0A20202D2D612D6D656E752D63616C6C6F75742D6261636B67726F756E642D636C69703A20636F6E74656E742D626F783B0D0A20202D2D612D706F7075706C6F762D7365617263682D6261722D70616464696E672D793A20';
wwv_flow_imp.g_varchar2_table(99) := '302E3572656D3B0D0A20202D2D612D706F7075706C6F762D7365617263682D6261722D70616464696E672D783A20766172282D2D612D706F7075706C6F762D7365617263682D6261722D70616464696E672D79293B0D0A20202D2D612D706F7075706C6F';
wwv_flow_imp.g_varchar2_table(100) := '762D636869702D70616464696E672D783A20302E323572656D3B0D0A20202D2D612D706F7075706C6F762D636869702D666F6E742D7765696768743A20766172282D2D612D636869702D76616C75652D666F6E742D7765696768742C20766172282D2D61';
wwv_flow_imp.g_varchar2_table(101) := '2D626173652D666F6E742D7765696768742D73656D69626F6C642C2035303029293B0D0A20202D2D612D706F7075706C6F762D636869702D6C696E652D6865696768743A20302E373572656D3B0D0A20202D2D612D706F7075706C6F762D636869702D72';
wwv_flow_imp.g_varchar2_table(102) := '656D6F76652D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D706F7075706C6F762D636869702D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303735293B0D0A20202D2D612D706F7075706C';
wwv_flow_imp.g_varchar2_table(103) := '6F762D636869702D626F726465722D77696474683A203170783B0D0A20202D2D612D706F7075706C6F762D636869702D626F726465722D636F6C6F723A20766172282D2D612D636869702D73746174652D626F726465722D636F6C6F722C20766172282D';
wwv_flow_imp.g_varchar2_table(104) := '2D612D636869702D747970652D626F726465722D636F6C6F722C20766172282D2D612D636869702D626F726465722D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D626F726465722D636F6C6F722C207267626128302C20302C2030';
wwv_flow_imp.g_varchar2_table(105) := '2C20302E30373529292929293B0D0A20202D2D612D72762D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D72762D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D72762D626F64792D70616464696E672D793A2030';
wwv_flow_imp.g_varchar2_table(106) := '2E323572656D3B0D0A20202D2D612D72762D626F64792D70616464696E672D783A203072656D3B0D0A20202D2D612D70657263656E742D63686172742D6865696768743A203172656D3B0D0A20202D2D612D70657263656E742D63686172742D6261636B';
wwv_flow_imp.g_varchar2_table(107) := '67726F756E642D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D7368616465293B0D0A20202D2D612D70657263656E742D63686172742D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D';
wwv_flow_imp.g_varchar2_table(108) := '70657263656E742D63686172742D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D70657263656E742D63686172742D6261722D6261636B67726F756E642D636F';
wwv_flow_imp.g_varchar2_table(109) := '6C6F723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D612D70657263656E742D63686172742D6261722D746578742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D636F6E747261';
wwv_flow_imp.g_varchar2_table(110) := '7374293B0D0A20202D2D612D70657263656E742D63686172742D6261722D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D7265706F72742D636F6E74726F6C73';
wwv_flow_imp.g_varchar2_table(111) := '2D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D626F726465722D636F6C6F723A2076';
wwv_flow_imp.g_varchar2_table(112) := '6172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D626F726465722D77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D77696474';
wwv_flow_imp.g_varchar2_table(113) := '68293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D6974656D2D73706163696E673A20302E323572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D73706163696E673A20302E3572656D3B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(114) := '612D7265706F72742D636F6E74726F6C732D63656C6C2D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D77696474683A2031382E373572656D3B0D0A';
wwv_flow_imp.g_varchar2_table(115) := '20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D6C696E652D6865696768743A20';
wwv_flow_imp.g_varchar2_table(116) := '3172656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D7265706F72';
wwv_flow_imp.g_varchar2_table(117) := '742D636F6E74726F6C732D63656C6C2D6C6162656C2D626F726465722D77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D7769647468293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D62';
wwv_flow_imp.g_varchar2_table(118) := '6F726465722D77696474683A20766172282D2D612D6669656C642D696E7075742D626F726465722D7769647468293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D626F726465722D636F6C6F723A20766172282D2D612D66';
wwv_flow_imp.g_varchar2_table(119) := '69656C642D696E7075742D626F726465722D636F6C6F72293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D626F726465722D7261646975733A20766172282D2D612D6669656C642D696E7075742D626F726465722D726164';
wwv_flow_imp.g_varchar2_table(120) := '697573293B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D666F6375732D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D626F726465722D636F6C6F72293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(121) := '2D612D7265706F72742D636F6E74726F6C732D696E7075742D70616464696E672D793A20302E3572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D72';
wwv_flow_imp.g_varchar2_table(122) := '65706F72742D636F6E74726F6C732D696E7075742D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D696E7075742D6C696E652D6865696768743A203172656D3B0D0A20202D2D75742D697272';
wwv_flow_imp.g_varchar2_table(123) := '2D7365617263682D627574746F6E2D636F6E7461696E65722D70616464696E672D696E6C696E653A20766172282D2D752D73706163652D70782C20317078293B0D0A20202D2D612D73706C69747465722D6261722D77696474683A20302E3572656D3B0D';
wwv_flow_imp.g_varchar2_table(124) := '0A20202D2D612D73706C69747465722D7468756D622D77696474683A20302E3572656D3B0D0A20202D2D612D73706C69747465722D7468756D622D6865696768743A203372656D3B0D0A20202D2D612D73706C69747465722D7468756D622D626F726465';
wwv_flow_imp.g_varchar2_table(125) := '722D7261646975733A203072656D3B0D0A20202D2D612D73746172726174696E672D73746172732D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D73746172726174696E672D73746172732D62672D636F6C6F723A20726762612830';
wwv_flow_imp.g_varchar2_table(126) := '2C20302C20302C20302E3135293B0D0A20202D2D612D73746172726174696E672D76616C75652D73706163696E673A20302E3572656D3B0D0A20202D2D612D7377697463682D77696474683A20322E373572656D3B0D0A20202D2D612D7377697463682D';
wwv_flow_imp.g_varchar2_table(127) := '70616464696E672D793A20302E31323572656D3B0D0A20202D2D612D7377697463682D70616464696E672D783A20302E31323572656D3B0D0A20202D2D612D7377697463682D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D';
wwv_flow_imp.g_varchar2_table(128) := '612D7377697463682D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D7377697463682D6163746976652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D7377697463682D686F7665722D6261636B67726F756E642D63';
wwv_flow_imp.g_varchar2_table(129) := '6F6C6F72293B0D0A20202D2D612D7377697463682D636865636B65642D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D612D7377697463682D636865636B65642D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(130) := '612D7377697463682D636865636B65642D6163746976652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D7377697463682D636865636B65642D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D737769';
wwv_flow_imp.g_varchar2_table(131) := '7463682D746F67676C652D77696474683A20312E323572656D3B0D0A20202D2D612D7377697463682D746F67676C652D6865696768743A20312E323572656D3B0D0A20202D2D612D746F6F6C6261722D6261636B67726F756E642D636F6C6F723A207661';
wwv_flow_imp.g_varchar2_table(132) := '72282D2D75742D726567696F6E2D6865616465722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D746F6F6C6261722D626F726465722D77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D7769647468';
wwv_flow_imp.g_varchar2_table(133) := '2C20317078293B0D0A20202D2D612D746F6F6C6261722D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D746F6F6C6261722D6974656D2D73706163696E673A20';
wwv_flow_imp.g_varchar2_table(134) := '302E3572656D3B0D0A20202D2D612D746F6F6C6261722D7365702D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F72293B0D0A20202D2D612D746F6F6C6261722D736D616C';
wwv_flow_imp.g_varchar2_table(135) := '6C2D627574746F6E2D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D746F6F6C6261722D736D616C6C2D627574746F6E2D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D74726565766965772D746F67676C652D73';
wwv_flow_imp.g_varchar2_table(136) := '697A653A203172656D3B0D0A20202D2D612D74726565766965772D6E6F64652D69636F6E2D73697A653A203172656D3B0D0A20202D2D612D74726565766965772D6E6F64652D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D747265';
wwv_flow_imp.g_varchar2_table(137) := '65766965772D6E6F64652D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D74726565766965772D6E6F64652D70616464696E672D793A20302E323572656D3B0D0A20202D2D612D74726565766965772D6E6F64652D70616464696E672D';
wwv_flow_imp.g_varchar2_table(138) := '783A20302E323572656D3B0D0A20202D2D612D74726565766965772D6E6F64652D746578742D636F6C6F723A20696E68657269743B0D0A20202D2D612D74726565766965772D6E6F64652D666F63757365642D736861646F773A20696E73657420302030';
wwv_flow_imp.g_varchar2_table(139) := '20302031707820726762612835372C203135352C203233342C20302E35293B0D0A20202D2D612D74726565766965772D6E6F64652D706C616365686F6C6465722D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D747265';
wwv_flow_imp.g_varchar2_table(140) := '65766965772D647261672D68656C7065722D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D612D636869702D70616464696E672D793A20302E31323572656D3B0D0A20202D2D612D636869702D70616464696E672D783A2030';
wwv_flow_imp.g_varchar2_table(141) := '2E323572656D3B0D0A20202D2D612D636869702D73706163696E673A20302E323572656D3B0D0A20202D2D612D636869702D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D636869702D6C696E652D6865696768743A203172656D3B';
wwv_flow_imp.g_varchar2_table(142) := '0D0A20202D2D612D636869702D6C6162656C2D73706163696E673A20302E323572656D3B0D0A20202D2D612D636869702D626F726465722D7261646975733A20302E323572656D3B0D0A20202D2D612D636869702D626F726465722D77696474683A2076';
wwv_flow_imp.g_varchar2_table(143) := '6172282D2D612D6669656C642D696E7075742D626F726465722D7769647468293B0D0A20202D2D612D636869702D626F726465722D636F6C6F723A20766172282D2D612D627574746F6E2D626F726465722D636F6C6F72293B0D0A20202D2D612D636869';
wwv_flow_imp.g_varchar2_table(144) := '702D686F7665722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D612D636869702D6163746976652D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C2030';
wwv_flow_imp.g_varchar2_table(145) := '2E3035293B0D0A20202D2D612D636869702D6170706C6965642D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303735293B0D0A20202D2D612D636869702D6170706C6965642D686F7665722D6261636B67726F75';
wwv_flow_imp.g_varchar2_table(146) := '6E642D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D636869702D72656D6F76652D686F7665722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(147) := '2D636869702D72656D6F76652D6163746976652D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303735293B0D0A20202D2D612D636869702D6170706C6965642D69732D6163746976652D72656D6F76652D686F76';
wwv_flow_imp.g_varchar2_table(148) := '65722D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E31293B0D0A20202D2D612D636869702D6170706C6965642D69732D6163746976652D72656D6F76652D6163746976652D6261636B67726F756E';
wwv_flow_imp.g_varchar2_table(149) := '642D636F6C6F723A2072676261283235352C203235352C203235352C20302E32293B0D0A20202D2D612D636869702D696E7075742D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D636869702D696E7075742D6C696E652D68656967';
wwv_flow_imp.g_varchar2_table(150) := '68743A203172656D3B0D0A20202D2D612D636F6D626F2D73656C6563742D69636F6E2D73697A653A203172656D3B0D0A20202D2D612D636F6D626F2D73656C6563742D6974656D2D73656C65637465642D6261636B67726F756E642D636F6C6F723A2076';
wwv_flow_imp.g_varchar2_table(151) := '6172282D2D75742D70616C657474652D7072696D6172792D7368616465293B0D0A20202D2D612D736561726368726573756C74732D6761703A203172656D3B0D0A20202D2D612D726573756C74736974656D2D6974656D2D6761703A203172656D3B0D0A';
wwv_flow_imp.g_varchar2_table(152) := '20202D2D612D726573756C74736974656D2D70616464696E672D783A203172656D3B0D0A20202D2D612D726573756C74736974656D2D70616464696E672D793A203172656D3B0D0A20202D2D612D726573756C74736974656D2D6261636B67726F756E64';
wwv_flow_imp.g_varchar2_table(153) := '2D636F6C6F723A20236666663B0D0A20202D2D612D726573756C74736974656D2D626F726465722D77696474683A203170783B0D0A20202D2D612D726573756C74736974656D2D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E';
wwv_flow_imp.g_varchar2_table(154) := '656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D726573756C74736974656D2D626F726465722D7261646975733A20302E323572656D3B0D0A20202D2D612D726573756C74736974656D2D636F6E74656E742D6761703A20302E32357265';
wwv_flow_imp.g_varchar2_table(155) := '6D3B0D0A20202D2D612D726573756C74736974656D2D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D726573756C74736974656D2D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D726573756C74736974';
wwv_flow_imp.g_varchar2_table(156) := '656D2D6865616465722D6761703A20302E3572656D3B0D0A20202D2D612D726573756C74736974656D2D6865616465722D73706163696E673A20302E323572656D3B0D0A20202D2D612D726573756C74736974656D2D7469746C652D666F6E742D73697A';
wwv_flow_imp.g_varchar2_table(157) := '653A203172656D3B0D0A20202D2D612D726573756C74736974656D2D7469746C652D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D726573756C74736974656D2D7375627469746C652D666F6E742D73697A653A20302E393337';
wwv_flow_imp.g_varchar2_table(158) := '3572656D3B0D0A20202D2D612D726573756C74736974656D2D7375627469746C652D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D726573756C74736974656D2D7375627469746C652D73706163696E673A20766172282D2D61';
wwv_flow_imp.g_varchar2_table(159) := '2D726573756C74736974656D2D6865616465722D73706163696E672C20302E323572656D293B0D0A20202D2D612D726573756C74736974656D2D6465736372697074696F6E2D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D7265';
wwv_flow_imp.g_varchar2_table(160) := '73756C74736974656D2D6465736372697074696F6E2D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D726573756C74736974656D2D617474726962757465732D666F6E742D73697A653A20302E3831323572656D3B0D0A20202D';
wwv_flow_imp.g_varchar2_table(161) := '2D612D726573756C74736974656D2D617474726962757465732D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D726573756C74736974656D2D617474726962757465732D6761703A203172656D3B0D0A20202D2D612D726573756C7473';
wwv_flow_imp.g_varchar2_table(162) := '6974656D2D6D6973632D666F6E742D73697A653A20302E3831323572656D3B0D0A20202D2D612D726573756C74736974656D2D6D6973632D6C696E652D6865696768743A203172656D3B0D0A20202D2D612D726573756C74736974656D2D6D6973632D74';
wwv_flow_imp.g_varchar2_table(163) := '6578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D726573756C74736974656D2D69636F6E2D70616464696E673A20302E3572656D3B0D0A20202D2D612D726573';
wwv_flow_imp.g_varchar2_table(164) := '756C74736974656D2D696E697469616C732D73697A653A203272656D3B0D0A20202D2D612D726573756C74736974656D2D696E697469616C732D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D612D726573756C74736974656D2D6261';
wwv_flow_imp.g_varchar2_table(165) := '6467652D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D612D726573756C74736974656D2D62616467652D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D726573756C74';
wwv_flow_imp.g_varchar2_table(166) := '736974656D2D62616467652D626F726465722D7261646975733A20766172282D2D75742D62616467652D626F726465722D7261646975732C20302E323572656D293B0D0A20202D2D612D726573756C74736974656D2D62616467652D70616464696E673A';
wwv_flow_imp.g_varchar2_table(167) := '20302E323572656D3B0D0A20202D2D612D736561726368726573756C74732D706167696E6174696F6E2D73706163696E673A203172656D3B0D0A20202D2D612D736561726368726573756C74732D706167696E6174696F6E2D6761703A203172656D3B0D';
wwv_flow_imp.g_varchar2_table(168) := '0A20202D2D612D736561726368726573756C74732D706167696E6174696F6E2D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D736561726368726573756C74732D7061';
wwv_flow_imp.g_varchar2_table(169) := '67696E6174696F6E2D666F6E742D73697A657A3A20302E38373572656D3B0D0A20202D2D612D736561726368726573756C74732D706167696E6174696F6E2D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D612D746F6F6C7469702D';
wwv_flow_imp.g_varchar2_table(170) := '666F6E742D73697A653A20302E3638373572656D3B0D0A20202D2D612D7370696E6E65722D73697A653A203272656D3B0D0A20202D2D612D7370696E6E65722D626F726465722D77696474683A20302E323572656D3B0D0A20202D2D612D7370696E6E65';
wwv_flow_imp.g_varchar2_table(171) := '722D636F6E7461696E65722D70616464696E673A20302E3572656D3B0D0A20202D2D612D6C6F76652D617065782D6D617267696E3A203020302E31323572656D3B0D0A20202D2D612D6C6F76652D617065782D686F7665722D746578742D636F6C6F723A';
wwv_flow_imp.g_varchar2_table(172) := '20766172282D2D612D70616C657474652D64616E6765722C2023463030293B0D0A20202D2D6A75692D6469616C6F672D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D726567696F6E2D6261636B67726F756E642D636F6C6F722C20';
wwv_flow_imp.g_varchar2_table(173) := '766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F7229293B0D0A20202D2D6A75692D6469616C6F672D746578742D636F6C6F723A20766172282D2D75742D726567696F6E2D746578742D636F6C6F722C20766172282D';
wwv_flow_imp.g_varchar2_table(174) := '2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F7229293B0D0A20202D2D6A75692D6469616C6F672D626F726465722D636F6C6F723A20766172282D2D75742D726567696F6E2D626F726465722D636F6C6F722C2076617228';
wwv_flow_imp.g_varchar2_table(175) := '2D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F7229293B0D0A20202D2D6A75692D6469616C6F672D626F726465722D77696474683A20303B0D0A20202D2D6A75692D6469616C6F672D626F726465722D7261646975733A20766172282D';
wwv_flow_imp.g_varchar2_table(176) := '2D75742D726567696F6E2D626F726465722D7261646975732C20766172282D2D75742D636F6D706F6E656E742D626F726465722D72616469757329293B0D0A20202D2D6A75692D6469616C6F672D736861646F773A20766172282D2D75742D736861646F';
wwv_flow_imp.g_varchar2_table(177) := '772D6C67292C2030203020302031707820766172282D2D75742D726567696F6E2D626F726465722D636F6C6F722C20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F7229293B0D0A20202D2D6A75692D6469616C6F672D666F';
wwv_flow_imp.g_varchar2_table(178) := '6E742D73697A653A20302E373572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D70616464696E672D793A20302E373572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D70616464696E672D783A2031';
wwv_flow_imp.g_varchar2_table(179) := '72656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D746578742D636F6C6F723A207661';
wwv_flow_imp.g_varchar2_table(180) := '72282D2D75742D636F6D706F6E656E742D746578742D7469746C652D636F6C6F72293B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D626F726465722D77696474683A20766172282D2D75742D726567696F6E2D626F726465722D7769';
wwv_flow_imp.g_varchar2_table(181) := '6474682C20766172282D2D75742D636F6D706F6E656E742D626F726465722D77696474682C2031707829293B0D0A20202D2D6A75692D6469616C6F672D7469746C656261722D626F726465722D636F6C6F723A20766172282D2D75742D726567696F6E2D';
wwv_flow_imp.g_varchar2_table(182) := '626F726465722D636F6C6F722C20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F7229293B0D0A20202D2D6A75692D6469616C6F672D7469746C652D666F6E742D73697A653A203172656D3B0D0A20202D2D6A75692D646961';
wwv_flow_imp.g_varchar2_table(183) := '6C6F672D7469746C652D6C696E652D6865696768743A20312E3572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73652D77696474683A20312E3572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73';
wwv_flow_imp.g_varchar2_table(184) := '652D6865696768743A20312E3572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73652D70616464696E672D793A20302E3572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73652D70616464696E67';
wwv_flow_imp.g_varchar2_table(185) := '2D783A20302E3572656D3B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73652D626F726465722D7261646975733A20766172282D2D612D627574746F6E2D626F726465722D7261646975732C20302E31323572656D293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(186) := '2D6A75692D6469616C6F672D7469746C652D636C6F73652D626F726465722D636F6C6F723A20766172282D2D612D627574746F6E2D626F726465722D636F6C6F72293B0D0A20202D2D6A75692D6469616C6F672D7469746C652D636C6F73652D69636F6E';
wwv_flow_imp.g_varchar2_table(187) := '2D73697A653A203172656D3B0D0A20202D2D6A75692D6469616C6F672D636F6E74656E742D70616464696E672D793A203072656D3B0D0A20202D2D6A75692D6469616C6F672D636F6E74656E742D70616464696E672D783A203072656D3B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(188) := '6A75692D6469616C6F672D627574746F6E70616E652D636F6E74656E742D70616464696E672D793A20302E373572656D3B0D0A20202D2D6A75692D6469616C6F672D627574746F6E70616E652D636F6E74656E742D70616464696E672D783A203172656D';
wwv_flow_imp.g_varchar2_table(189) := '3B0D0A20202D2D6A75692D6469616C6F672D627574746F6E70616E652D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D6A75692D646174657069636B65722D776964';
wwv_flow_imp.g_varchar2_table(190) := '74683A2031372E3572656D3B0D0A20202D2D6A75692D646174657069636B65722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6A75692D6461';
wwv_flow_imp.g_varchar2_table(191) := '74657069636B65722D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D6A75692D646174657069636B65722D626F726465722D7261646975733A20302E3572656D3B0D';
wwv_flow_imp.g_varchar2_table(192) := '0A20202D2D6A75692D646174657069636B65722D70616464696E673A20302E3572656D3B0D0A20202D2D6A75692D746F6F6C7469702D626F726465722D7261646975733A20302E31323572656D3B0D0A20202D2D6A75692D746F6F6C7469702D70616464';
wwv_flow_imp.g_varchar2_table(193) := '696E673A20302E3572656D3B0D0A20202D2D6F6A65742D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D6F6A65742D736D616C6C2D666F6E742D73697A653A20302E373572656D3B0D0A20202D2D6F6A65742D6D656469756D2D666F6E';
wwv_flow_imp.g_varchar2_table(194) := '742D73697A653A203172656D3B0D0A20202D2D6F6A65742D6C617267652D666F6E742D73697A653A20312E31323572656D3B0D0A20202D2D6F6A65742D6C61726765722D666F6E742D73697A653A20312E323572656D3B0D0A20202D2D6F6A65742D746F';
wwv_flow_imp.g_varchar2_table(195) := '6F6C7469702D7072696D6172792D746578742D636F6C6F723A20233030303030303B0D0A20202D2D6F6A65742D746F6F6C7469702D7365636F6E646172792D746578742D636F6C6F723A207267626128302C20302C20302C20302E3635293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(196) := '2D6F6A65742D746F6F6C7469702D64697361626C65642D746578742D636F6C6F723A207267626128302C20302C20302C20302E34293B0D0A20202D2D612D6972722D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20726762';
wwv_flow_imp.g_varchar2_table(197) := '6128302C20302C20302C20302E3035293B0D0A20202D2D612D6972722D627574746F6E2D6164642D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D612D6972722D627574746F6E2D6164';
wwv_flow_imp.g_varchar2_table(198) := '642D686F7665722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D636F6C6F722D736368656D653A206C696768743B0D0A20202D2D75742D70616C65';
wwv_flow_imp.g_varchar2_table(199) := '7474652D67656E657269633A20236632663266323B0D0A20202D2D75742D70616C657474652D67656E657269632D636F6E74726173743A20233030303B0D0A20202D2D75742D70616C657474652D67656E657269632D73686164653A2023663966396639';
wwv_flow_imp.g_varchar2_table(200) := '3B0D0A20202D2D75742D70616C657474652D67656E657269632D746578743A20233030303B0D0A20202D2D612D67762D6865616465722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D726567696F6E2D6865616465722D6261636B';
wwv_flow_imp.g_varchar2_table(201) := '67726F756E642D636F6C6F72293B0D0A20202D2D75742D7265706F72742D63656C6C2D616C742D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A20202D2D75742D7265706F72742D6865616465722D';
wwv_flow_imp.g_varchar2_table(202) := '6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D75742D6865616465722D626F782D736861646F773A206E6F6E653B0D0A20202D2D75742D6865616465722D626F726465722D636F6C6F72';
wwv_flow_imp.g_varchar2_table(203) := '3A207472616E73706172656E743B0D0A20202D2D75742D6C6F676F2D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D626F6C642C20373030293B0D0A20202D2D75742D6C6F676F2D696D672D7370616369';
wwv_flow_imp.g_varchar2_table(204) := '6E673A20302E3572656D3B0D0A20202D2D75742D666F6F7465722D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D75742D666F6F7465722D626F726465722D636F6C6F723A207267626128302C20302C20302C';
wwv_flow_imp.g_varchar2_table(205) := '20302E3035293B0D0A20202D2D75742D666F6F7465722D6974656D2D73706163696E673A20302E373572656D3B0D0A20202D2D75742D6E6176746162732D6974656D2D626F726465722D77696474683A203170783B0D0A20202D2D75742D6E6176746162';
wwv_flow_imp.g_varchar2_table(206) := '732D6974656D2D686967686C696768742D636F6C6F723A207472616E73706172656E743B0D0A20202D2D75742D6E6176746162732D6974656D2D686967686C696768742D77696474683A203072656D3B0D0A20202D2D75742D6E6176746162732D697465';
wwv_flow_imp.g_varchar2_table(207) := '6D2D6163746976652D686967686C696768742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D75742D6E61766261722D627574746F6E2D62616467652D6261636B67726F756E642D636F6C6F723A2072';
wwv_flow_imp.g_varchar2_table(208) := '67626128302C20302C20302C20302E33293B0D0A20202D2D75742D6E61766261722D627574746F6E2D62616467652D626F726465722D7261646975733A20766172282D2D75742D62616467652D626F726465722D7261646975732C203172656D293B0D0A';
wwv_flow_imp.g_varchar2_table(209) := '20202D2D75742D626F64792D6E61762D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D75742D626F64792D7469746C652D6261636B64726F702D66696C7465723A20';
wwv_flow_imp.g_varchar2_table(210) := '736174757261746528313830252920626C757228387078293B0D0A20202D2D75742D62726561646372756D622D726567696F6E2D73706163696E673A20302E3572656D3B0D0A20202D2D75742D62726561646372756D622D7469746C652D666F6E742D77';
wwv_flow_imp.g_varchar2_table(211) := '65696768743A203730303B0D0A20202D2D75742D62726561646372756D622D6974656D2D6163746976652D746578742D636F6C6F723A20766172282D2D75742D626F64792D7469746C652D746578742D636F6C6F72293B0D0A20202D2D75742D736D6172';
wwv_flow_imp.g_varchar2_table(212) := '742D66696C7465722D6D61782D77696474683A20333072656D3B0D0A20202D2D75742D6865726F2D726567696F6E2D7469746C652D746578742D636F6C6F723A20766172282D2D75742D626F64792D7469746C652D746578742D636F6C6F72293B0D0A20';
wwv_flow_imp.g_varchar2_table(213) := '202D2D75742D726567696F6E2D626F726465722D77696474683A203170783B0D0A20202D2D75742D726567696F6E2D626F782D736861646F773A20766172282D2D75742D736861646F772D736D293B0D0A20202D2D75742D726567696F6E2D6D61726769';
wwv_flow_imp.g_varchar2_table(214) := '6E3A203172656D3B0D0A20202D2D75742D726567696F6E2D666F6E742D73697A653A20302E38373572656D3B0D0A20202D2D75742D726567696F6E2D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D75742D726567696F6E2D686561';
wwv_flow_imp.g_varchar2_table(215) := '6465722D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E303735293B0D0A20202D2D75742D726567696F6E2D626F64792D70616464696E672D793A203172656D3B0D0A20202D2D75742D726567696F6E2D626F64792D706164';
wwv_flow_imp.g_varchar2_table(216) := '64696E672D783A203172656D3B0D0A20202D2D75742D726567696F6E2D627574746F6E732D70616464696E672D793A20302E3572656D3B0D0A20202D2D75742D726567696F6E2D627574746F6E732D70616464696E672D783A20302E373572656D3B0D0A';
wwv_flow_imp.g_varchar2_table(217) := '20202D2D75742D627574746F6E2D726567696F6E2D626F782D736861646F773A20766172282D2D75742D736861646F772D736D293B0D0A20202D2D75742D636865636B626F782D6974656D2D73706163696E673A203172656D3B0D0A20202D2D75742D78';
wwv_flow_imp.g_varchar2_table(218) := '732D6669656C642D696E7075742D666F6E742D73697A653A203172656D3B0D0A20202D2D75742D78732D6669656C642D696E7075742D6C696E652D6865696768743A20312E323572656D3B0D0A20202D2D75742D6C6F67696E2D706167652D6261636B67';
wwv_flow_imp.g_varchar2_table(219) := '726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D75742D6C6F67696E2D726567696F6E2D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3635293B0D0A20202D2D75742D6C6F6769';
wwv_flow_imp.g_varchar2_table(220) := '6E2D726567696F6E2D66696C7465723A20626C757228347078293B0D0A20202D2D75742D6C6F67696E2D726567696F6E2D626F782D736861646F773A20766172282D2D75742D736861646F772D6C67293B0D0A20202D2D612D66732D746F67676C652D62';
wwv_flow_imp.g_varchar2_table(221) := '6F726465722D636F6C6F723A20766172282D2D612D627574746F6E2D626F726465722D636F6C6F72293B0D0A20202D2D612D66732D746F67676C652D626F726465722D77696474683A20766172282D2D612D627574746F6E2D626F726465722D77696474';
wwv_flow_imp.g_varchar2_table(222) := '68293B0D0A20202D2D612D66732D746F67676C652D626F726465722D7261646975733A20766172282D2D612D627574746F6E2D626F726465722D726164697573293B0D0A20202D2D612D66732D746F67676C652D746578742D636F6C6F723A2076617228';
wwv_flow_imp.g_varchar2_table(223) := '2D2D612D627574746F6E2D746578742D636F6C6F72293B0D0A20202D2D612D66732D746F67676C652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D';
wwv_flow_imp.g_varchar2_table(224) := '66732D7365617263682D636F6E7461696E65722D626F726465722D77696474683A20766172282D2D612D627574746F6E2D626F726465722D7769647468293B0D0A20202D2D612D66732D7365617263682D636F6E7461696E65722D626F726465722D636F';
wwv_flow_imp.g_varchar2_table(225) := '6C6F723A20766172282D2D612D627574746F6E2D626F726465722D636F6C6F72293B0D0A20202D2D75742D616C6572742D7469746C652D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D73656D69626F6C';
wwv_flow_imp.g_varchar2_table(226) := '642C20353030293B0D0A20202D2D75742D616C6572742D626F782D736861646F773A20766172282D2D75742D736861646F772D736D293B0D0A20202D2D6D672D6374726C2D67726F75702D627574746F6E2D746578742D636F6C6F723A20233030303B0D';
wwv_flow_imp.g_varchar2_table(227) := '0A20202D2D6D672D706F7075702D636F6E74656E742D626F782D736861646F773A20766172282D2D75742D736861646F772D6C67293B0D0A20202D2D612D6D61702D6C6567656E642D7469746C652D746578742D636F6C6F723A20766172282D2D75742D';
wwv_flow_imp.g_varchar2_table(228) := '636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D75742D636172646C6973742D626F782D736861646F773A20766172282D2D75742D736861646F772D736D293B0D0A20202D2D75742D6C696E6B736C6973742D617272';
wwv_flow_imp.g_varchar2_table(229) := '6F772D636F6C6F723A207267626128302C20302C20302C20302E32293B0D0A20202D2D75742D746162732D6974656D2D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D';
wwv_flow_imp.g_varchar2_table(230) := '0A20202D2D75742D746162732D6974656D2D6163746976652D746578742D636F6C6F723A20766172282D2D75742D6C696E6B2D746578742D636F6C6F72293B0D0A20202D2D75742D746162732D6974656D2D68696E742D686967686C696768742D636F6C';
wwv_flow_imp.g_varchar2_table(231) := '6F723A207267626128302C20302C20302C20302E32293B0D0A20202D2D75742D746162732D6974656D2D6163746976652D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D626F6C642C20373030293B0D0A';
wwv_flow_imp.g_varchar2_table(232) := '20202D2D75742D636F6D6D656E742D636861742D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A20202D2D75742D636F6D6D656E742D636861742D6163746976652D6261636B67726F756E642D636F';
wwv_flow_imp.g_varchar2_table(233) := '6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D75742D726573756C7473726567696F6E2D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D75742D726573756C7473726567696F6E2D626F726465722D';
wwv_flow_imp.g_varchar2_table(234) := '636F6C6F723A20766172282D2D75742D726567696F6E2D626F726465722D636F6C6F72293B0D0A20202D2D75742D726573756C7473726567696F6E2D7365617263682D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E31293B';
wwv_flow_imp.g_varchar2_table(235) := '0D0A20202D2D75742D726573756C7473726567696F6E2D7365617263682D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D75742D77702D6D61726B65722D636F6C6F723A202364396439';
wwv_flow_imp.g_varchar2_table(236) := '64393B0D0A20202D2D75742D77702D747261636B2D636F6C6F723A20236439643964393B0D0A20202D2D612D7172636F64652D73697A653A203872656D3B0D0A20202D2D612D7172636F64652D73697A652D736D3A203872656D3B0D0A20202D2D612D71';
wwv_flow_imp.g_varchar2_table(237) := '72636F64652D73697A652D6D643A20313672656D3B0D0A20202D2D612D7172636F64652D73697A652D6C673A20333272656D3B0D0A20202D2D612D636861742D6261636B67726F756E643A20766172282D2D75742D626F64792D6261636B67726F756E64';
wwv_flow_imp.g_varchar2_table(238) := '2D636F6C6F72293B0D0A20202D2D612D636861742D7469746C652D6261636B67726F756E643A20766172282D2D75742D626F64792D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D636861742D7469746C652D636F6C6F723A20766172';
wwv_flow_imp.g_varchar2_table(239) := '282D2D75742D636F6D706F6E656E742D746578742D7469746C652D636F6C6F72293B0D0A20202D2D612D636861742D626F64792D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D626F64792D6261636B67726F756E642D636F6C6F72';
wwv_flow_imp.g_varchar2_table(240) := '293B0D0A20202D2D612D636861742D757365722D7072696D6172792D69636F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D612D636861742D757365722D7072696D61';
wwv_flow_imp.g_varchar2_table(241) := '72792D69636F6E2D746578742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D612D636861742D757365722D7072696D6172792D6D6573736167652D6261636B67726F756E642D';
wwv_flow_imp.g_varchar2_table(242) := '636F6C6F723A207267626128302C20302C20302C20302E3135293B0D0A20202D2D612D636861742D757365722D7072696D6172792D746578742D636F6C6F723A20766172282D2D75742D626F64792D746578742D636F6C6F72293B0D0A20202D2D612D63';
wwv_flow_imp.g_varchar2_table(243) := '6861742D757365722D7365636F6E646172792D69636F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D70616C657474652D64616E676572293B0D0A20202D2D612D636861742D757365722D7365636F6E646172792D69636F6E2D';
wwv_flow_imp.g_varchar2_table(244) := '746578742D636F6C6F723A20766172282D2D75742D70616C657474652D64616E6765722D636F6E7472617374293B0D0A20202D2D612D636861742D757365722D7365636F6E646172792D6D6573736167652D6261636B67726F756E642D636F6C6F723A20';
wwv_flow_imp.g_varchar2_table(245) := '7267626128302C20302C20302C20302E3035293B0D0A20202D2D612D636861742D757365722D7365636F6E646172792D746578742D636F6C6F723A20766172282D2D75742D626F64792D746578742D636F6C6F72293B0D0A20202D2D612D636861742D6D';
wwv_flow_imp.g_varchar2_table(246) := '6573736167652D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A20202D2D612D636861742D696E7075742D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C';
wwv_flow_imp.g_varchar2_table(247) := '6F723A20236536653665363B0D0A20202D2D612D636861742D696E7075742D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D636861742D6D6573736167652D616374696F6E2D6275';
wwv_flow_imp.g_varchar2_table(248) := '74746F6E2D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D636861742D6D6573736167652D616374696F6E2D627574746F6E2D73746174652D6261636B67726F756E642D636F6C6F723A20236638663866383B0D0A20202D';
wwv_flow_imp.g_varchar2_table(249) := '2D612D636861742D6D6573736167652D6572726F722D69636F6E2D636F6C6F723A20766172282D2D75742D70616C657474652D64616E676572293B0D0A20202D2D612D636861742D7472616E7363726970742D6F75746C696E652D636F6C6F723A207661';
wwv_flow_imp.g_varchar2_table(250) := '72282D2D75742D666F6375732D6F75746C696E652D636F6C6F722C202D7765626B69742D666F6375732D72696E672D636F6C6F72293B0D0A20202D2D612D636861742D766965772D6D6F72652D627574746F6E2D6261636B67726F756E642D636F6C6F72';
wwv_flow_imp.g_varchar2_table(251) := '3A20766172282D2D75742D626F64792D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D636861742D766965772D6D6F72652D627574746F6E2D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E35293B0D0A20';
wwv_flow_imp.g_varchar2_table(252) := '202D2D612D636861742D766965772D6D6F72652D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D636861742D766965772D6D6F72652D627574746F6E2D666F6375732D6261636B67';
wwv_flow_imp.g_varchar2_table(253) := '726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D636861742D636C69656E742D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D66632D6E65757472616C2D62672D636F6C6F723A207267626128302C2030';
wwv_flow_imp.g_varchar2_table(254) := '2C20302C20302E32293B0D0A20202D2D66632D6E65757472616C2D746578742D636F6C6F723A20233030303B0D0A20202D2D66632D6576656E742D73656C65637465642D6F7665726C61792D636F6C6F723A207267626128302C20302C20302C20302E32';
wwv_flow_imp.g_varchar2_table(255) := '293B0D0A20202D2D66632D6E6F6E2D627573696E6573732D636F6C6F723A207267626128302C20302C20302C20302E32293B0D0A20202D2D612D6469616772616D2D6261636B67726F756E643A20236632663266323B0D0A20202D2D612D646961677261';
wwv_flow_imp.g_varchar2_table(256) := '6D2D656C656D656E742D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D626F64792D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D6469616772616D2D656C656D656E742D746578742D636F6C6F723A2076617228';
wwv_flow_imp.g_varchar2_table(257) := '2D2D75742D626F64792D746578742D636F6C6F72293B0D0A20202D2D612D6469616772616D2D656C656D656E742D736861646F773A207267626128302C20302C20302C20302E332920302036707820313270783B0D0A20202D2D612D6469616772616D2D';
wwv_flow_imp.g_varchar2_table(258) := '656C656D656E742D69636F6E2D636F6C6F723A20236666663B0D0A20202D2D612D6469616772616D2D656C656D656E742D69636F6E2D6261636B67726F756E642D636F6C6F723A20236363636363633B0D0A20202D2D612D6469616772616D2D656C656D';
wwv_flow_imp.g_varchar2_table(259) := '656E742D6469616D6F6E642D69636F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D752D636F6C6F722D3338293B0D0A20202D2D612D6469616772616D2D656C656D656E742D726563742D69636F6E2D6261636B67726F756E642D636F';
wwv_flow_imp.g_varchar2_table(260) := '6C6F723A20766172282D2D752D636F6C6F722D3331293B0D0A20202D2D612D6469616772616D2D656C656D656E742D7465726D696E61746F722D746578742D636F6C6F723A20236666663B0D0A20202D2D612D6469616772616D2D656C656D656E742D74';
wwv_flow_imp.g_varchar2_table(261) := '65726D696E61746F722D7374617475732D69636F6E2D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D6469616772616D2D656C656D656E742D7465726D696E61746F722D6261636B67726F756E642D636F6C6F723A207267';
wwv_flow_imp.g_varchar2_table(262) := '626128302C20302C20302C20302E3935293B0D0A20202D2D612D6469616772616D2D656C656D656E742D636F6E7461696E65722D69636F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D752D636F6C6F722D3237293B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(263) := '2D6469616772616D2D656C656D656E742D636F6E7461696E65722D627574746F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D752D636F6C6F722D3432293B0D0A20202D2D612D6469616772616D2D656C656D656E742D636F6E746169';
wwv_flow_imp.g_varchar2_table(264) := '6E65722D6368696C6472656E2D636F6E7461696E65722D6261636B67726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D6469616772616D2D656C656D656E742D737562636F6E7461696E65722D626F64792D6261636B67726F756E';
wwv_flow_imp.g_varchar2_table(265) := '642D636F6C6F723A20236363636363633B0D0A20202D2D612D6469616772616D2D656C656D656E742D737562636F6E7461696E65722D6865616465722D746578742D636F6C6F723A20233030303B0D0A20202D2D612D6469616772616D2D6C6162656C2D';
wwv_flow_imp.g_varchar2_table(266) := '6261636B67726F756E642D636F6C6F723A20766172282D2D752D636F6C6F722D3435293B0D0A20202D2D612D6469616772616D2D6C6162656C2D746578742D636F6C6F723A20766172282D2D752D636F6C6F722D34352D636F6E7472617374293B0D0A20';
wwv_flow_imp.g_varchar2_table(267) := '202D2D612D6469616772616D2D6C696E6B2D626F726465722D636F6C6F723A20766172282D2D752D636F6C6F722D3434293B0D0A20202D2D612D6469616772616D2D6E6176696761746F722D626F726465722D636F6C6F723A20766172282D2D75742D70';
wwv_flow_imp.g_varchar2_table(268) := '616C657474652D7072696D617279293B0D0A20202D2D612D6469616772616D2D6E6176696761746F722D6261636B67726F756E642D636F6C6F723A20766172282D2D612D6469616772616D2D6261636B67726F756E64293B0D0A20202D2D612D64696167';
wwv_flow_imp.g_varchar2_table(269) := '72616D2D63656C6C2D686967686C696768743A20766172282D2D75742D70616C657474652D73756363657373293B0D0A20202D2D612D6469616772616D2D726F7574652D7465726D696E617465643A20766172282D2D75742D70616C657474652D776172';
wwv_flow_imp.g_varchar2_table(270) := '6E696E67293B0D0A20202D2D612D6469616772616D2D726F7574652D6661756C7465643A20766172282D2D75742D70616C657474652D64616E676572293B0D0A20202D2D612D6469616772616D2D726F7574652D6163746976653A20766172282D2D7574';
wwv_flow_imp.g_varchar2_table(271) := '2D70616C657474652D7072696D617279293B0D0A20202D2D612D6469616772616D2D726F7574652D636F6D706C657465643A20766172282D2D75742D70616C657474652D73756363657373293B0D0A20202D2D612D6469616772616D2D726F7574652D64';
wwv_flow_imp.g_varchar2_table(272) := '656661756C743A20766172282D2D612D6469616772616D2D726F7574652D636F6D706C65746564293B0D0A20202D2D612D6469616772616D2D726F7574652D77616974696E673A20766172282D2D75742D70616C657474652D696E666F293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(273) := '2D612D6469616772616D2D726F7574652D73757370656E6465643A20766172282D2D75742D70616C657474652D7761726E696E672D7368616465293B0D0A20202D2D612D63722D636865636B626F782D6261636B67726F756E642D636F6C6F723A202366';
wwv_flow_imp.g_varchar2_table(274) := '39663966393B0D0A20202D2D612D63722D636865636B626F782D746578742D636F6C6F723A20766172282D2D612D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D75742D62616467652D626F726465722D726164697573';
wwv_flow_imp.g_varchar2_table(275) := '3A203172656D3B0D0A20202D2D75742D616C7465726E6174652D68656164696E672D666F6E742D66616D696C793A20766172282D2D612D626173652D666F6E742D66616D696C792D7365726966293B0D0A20202D2D75742D616C7465726E6174652D6865';
wwv_flow_imp.g_varchar2_table(276) := '6164696E672D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D6E6F726D616C293B0D0A20202D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F723A207267626128302C20302C20302C2030';
wwv_flow_imp.g_varchar2_table(277) := '2E31293B0D0A20202D2D75742D636F6D706F6E656E742D626F726465722D77696474683A203170783B0D0A20202D2D75742D636F6D706F6E656E742D626F726465722D7261646975733A20302E323572656D3B0D0A20202D2D75742D636F6D706F6E656E';
wwv_flow_imp.g_varchar2_table(278) := '742D626F782D736861646F773A20766172282D2D75742D736861646F772D6C67293B0D0A20202D2D75742D636F6D706F6E656E742D686967686C696768742D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235';
wwv_flow_imp.g_varchar2_table(279) := '293B0D0A20202D2D75742D636F6D706F6E656E742D746F6F6C6261722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D';
wwv_flow_imp.g_varchar2_table(280) := '77696474683A20766172282D2D75742D636F6D706F6E656E742D626F726465722D7769647468293B0D0A20202D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D';
wwv_flow_imp.g_varchar2_table(281) := '0A20202D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F723A20233030303B0D0A20202D2D75742D636F6D706F6E656E742D746578742D7469746C652D636F6C6F723A20233030303B0D0A20202D2D75742D636F6D706F6E';
wwv_flow_imp.g_varchar2_table(282) := '656E742D746578742D7375627469746C652D636F6C6F723A207267626128302C20302C20302C20302E3835293B0D0A20202D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F723A207267626128302C20302C20302C20302E3635';
wwv_flow_imp.g_varchar2_table(283) := '293B0D0A20202D2D75742D636F6D706F6E656E742D69636F6E2D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D75742D636F6D706F6E656E742D69636F6E2D636F6C6F723A';
wwv_flow_imp.g_varchar2_table(284) := '20766172282D2D75742D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D75742D636F6D706F6E656E742D62616467652D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D';
wwv_flow_imp.g_varchar2_table(285) := '0A20202D2D75742D636F6D706F6E656E742D62616467652D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A20202D2D75742D636F6D706F6E656E742D62616467652D';
wwv_flow_imp.g_varchar2_table(286) := '626F726465722D7261646975733A20302E323572656D3B0D0A20202D2D75742D736861646F772D736D3A203020302E31323572656D20302E323572656D202D302E31323572656D207267626128302C20302C20302C20302E31293B0D0A20202D2D75742D';
wwv_flow_imp.g_varchar2_table(287) := '736861646F772D6D643A203020302E373572656D20312E3572656D202D302E373572656D207267626128302C20302C20302C20302E33293B0D0A20202D2D75742D736861646F772D6C673A203020312E3572656D203372656D202D312E3572656D207267';
wwv_flow_imp.g_varchar2_table(288) := '626128302C20302C20302C20302E33293B0D0A20202D2D75742D626F726465722D7261646975732D736D3A20302E31323572656D3B0D0A20202D2D75742D626F726465722D7261646975732D6D643A20302E323572656D3B0D0A20202D2D75742D626F72';
wwv_flow_imp.g_varchar2_table(289) := '6465722D7261646975732D6C673A20302E3572656D3B0D0A20202D2D75742D626F726465722D7261646975733A20766172282D2D75742D626F726465722D7261646975732D6D64293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D74726565766965';
wwv_flow_imp.g_varchar2_table(290) := '772D6E6F64652D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D73656D69626F6C642C20353030293B0D0A20202D2D75742D6865726F2D726567696F6E2D7469746C652D666F6E742D7765696768743A20';
wwv_flow_imp.g_varchar2_table(291) := '766172282D2D612D626173652D666F6E742D7765696768742D626F6C642C20373030293B0D0A20202D2D75742D636F6E74656E742D626C6F636B2D6865616465722D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D776569';
wwv_flow_imp.g_varchar2_table(292) := '6768742D626F6C642C20373030293B0D0A20202D2D75742D746162732D6974656D2D68696E742D686967686C696768742D77696474683A20302E323572656D3B0D0A7D0D0A2E742D547265654E6176202E69732D63757272656E742C0D0A2E742D547265';
wwv_flow_imp.g_varchar2_table(293) := '654E6176202E69732D63757272656E742D2D746F70207B0D0A20202D2D612D74726565766965772D6E6F64652D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D626F6C642C20766172282D2D752D666F6E';
wwv_flow_imp.g_varchar2_table(294) := '742D7765696768742D626F6C642C2037303029293B0D0A7D0D0A2E742D4865616465723A6265666F7265207B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D75742D6865616465722D73747269702D6261636B67726F756E642D63';
wwv_flow_imp.g_varchar2_table(295) := '6F6C6F722C20766172282D2D75742D70616C657474652D7072696D61727929293B0D0A2020636F6E74656E743A2022223B0D0A2020646973706C61793A20626C6F636B3B0D0A2020626C6F636B2D73697A653A20766172282D2D75742D6865616465722D';
wwv_flow_imp.g_varchar2_table(296) := '73747269702D73697A652C20766172282D2D752D73706163652D315F352C20302E33373572656D29293B0D0A7D0D0A2E742D427574746F6E2E742D427574746F6E2D2D6865616465722E69732D6163746976653A6E6F74283A686F7665722C203A666F63';
wwv_flow_imp.g_varchar2_table(297) := '757329207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A207472616E73706172656E';
wwv_flow_imp.g_varchar2_table(298) := '743B0D0A7D0D0A2E742D427574746F6E2E742D427574746F6E2D2D686561646572207B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20636F6C6F722D6D697828696E20737267622C2063757272656E74';
wwv_flow_imp.g_varchar2_table(299) := '436F6C6F722038252C207472616E73706172656E74293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20636F6C6F722D6D697828696E20737267622C2063757272656E74436F6C6F72203132252C20';
wwv_flow_imp.g_varchar2_table(300) := '7472616E73706172656E74293B0D0A7D0D0A2E752D70616464696E672D696E6C696E652D64796E616D6963207B0D0A202070616464696E672D696E6C696E653A20766172282D2D75742D626F64792D636F6E74656E742D70616464696E672D782C207661';
wwv_flow_imp.g_varchar2_table(301) := '72282D2D752D73706163652D342C203172656D29293B0D0A7D0D0A2E612D4952522D736561726368207B0D0A2020626F726465722D77696474683A20766172282D2D612D6669656C642D696E7075742D626F726465722D77696474682C20766172282D2D';
wwv_flow_imp.g_varchar2_table(302) := '752D626F726465722D772D312C2031707829293B0D0A2020626F726465722D7374796C653A20766172282D2D612D6669656C642D696E7075742D626F726465722D7374796C652C20736F6C6964293B0D0A2020626F726465722D636F6C6F723A20766172';
wwv_flow_imp.g_varchar2_table(303) := '282D2D612D6669656C642D696E7075742D73746174652D626F726465722D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D626F726465722D636F6C6F7229293B0D0A2020626F726465722D7261646975733A20766172282D2D612D66';
wwv_flow_imp.g_varchar2_table(304) := '69656C642D696E7075742D626F726465722D7261646975732C20766172282D2D752D7261646975732D78732C20302E31323572656D29293B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D7374';
wwv_flow_imp.g_varchar2_table(305) := '6174652D6261636B67726F756E642D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F7229293B0D0A2020706F736974696F6E3A2072656C61746976653B0D0A202070616464696E672D626C6F63';
wwv_flow_imp.g_varchar2_table(306) := '6B3A2063616C6328766172282D2D752D73706163652D312C20302E323572656D29202D20766172282D2D75742D6972722D7365617263682D626F726465722D77696474682C20766172282D2D752D626F726465722D772D312C203170782929293B0D0A20';
wwv_flow_imp.g_varchar2_table(307) := '2070616464696E672D696E6C696E653A2063616C6328766172282D2D752D73706163652D312C20302E323572656D29202D20766172282D2D75742D6972722D7365617263682D626F726465722D77696474682C20766172282D2D752D626F726465722D77';
wwv_flow_imp.g_varchar2_table(308) := '2D312C203170782929293B0D0A7D0D0A2E612D4952522D7365617263683A666F6375732C0D0A2E612D4952522D7365617263683A666F6375732D77697468696E207B0D0A20202D2D612D6669656C642D696E7075742D73746174652D6261636B67726F75';
wwv_flow_imp.g_varchar2_table(309) := '6E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D6669656C642D696E7075742D73746174652D626F726465722D636F6C6F723A20766172282D2D';
wwv_flow_imp.g_varchar2_table(310) := '612D6669656C642D696E7075742D666F6375732D626F726465722D636F6C6F72293B0D0A20202D2D612D6669656C642D696E7075742D73746174652D746578742D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D7465';
wwv_flow_imp.g_varchar2_table(311) := '78742D636F6C6F72293B0D0A7D0D0A2E612D4952522D7365617263683A666F6375732D77697468696E3A6E6F74282E612D4952522D73656172636850616E656C2D2D69734F70656E293A6E6F74283A686173282E612D4952522D627574746F6E3A666F63';
wwv_flow_imp.g_varchar2_table(312) := '757329293A6E6F74283A686173282E612D4952522D627574746F6E3A666F6375732D76697369626C652929207B0D0A20206F75746C696E653A20766172282D2D75742D666F6375732D6F75746C696E652C206175746F20766172282D2D752D626F726465';
wwv_flow_imp.g_varchar2_table(313) := '722D772D312C203170782920766172282D2D75742D666F6375732D6F75746C696E652D636F6C6F722C202D7765626B69742D666F6375732D72696E672D636F6C6F7229293B0D0A20206F75746C696E652D6F66667365743A20766172282D2D75742D666F';
wwv_flow_imp.g_varchar2_table(314) := '6375732D6F75746C696E652D6F6666736574293B0D0A7D0D0A2E612D4952522D736561726368202E612D4952522D627574746F6E207B0D0A2020626F726465722D7261646975733A20766172282D2D612D627574746F6E2D626F726465722D7261646975';
wwv_flow_imp.g_varchar2_table(315) := '732C20766172282D2D752D7261646975732D78732C20302E31323572656D29293B0D0A7D0D0A2E612D4952522D736561726368202E612D4952522D627574746F6E2D2D636F6C5365617263682C0D0A2E612D4952522D736561726368202E612D4952522D';
wwv_flow_imp.g_varchar2_table(316) := '627574746F6E2D2D6D6963726F70686F6E65207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D0D0A2E612D4952522D736561726368202E612D4952522D7365617263682D6669';
wwv_flow_imp.g_varchar2_table(317) := '656C64207B0D0A20206261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020626F726465722D77696474683A20303B0D0A202070616464696E672D626C6F636B3A20766172282D2D752D73706163652D312C20302E323572';
wwv_flow_imp.g_varchar2_table(318) := '656D293B0D0A202070616464696E672D696E6C696E653A20766172282D2D752D73706163652D305F352C20302E31323572656D293B0D0A20206F75746C696E653A206E6F6E653B0D0A7D0D0A2E612D4952522D746F6F6C6261722D2D61692D656E61626C';
wwv_flow_imp.g_varchar2_table(319) := '65643A686173282E612D4952522D627574746F6E2D2D6D6963726F70686F6E6529202E612D4952522D636C656172427574746F6E207B0D0A2020696E7365742D696E6C696E652D656E643A20766172282D2D752D73706163652D372C20312E373572656D';
wwv_flow_imp.g_varchar2_table(320) := '293B0D0A7D0D0A2E612D4952522D746F6F6C6261722D2D61692D656E61626C6564202E612D4952522D7365617263684669656C64436F6E7461696E6572207B0D0A2020706F736974696F6E3A20756E7365743B0D0A7D0D0A2E612D4952522D746F6F6C62';
wwv_flow_imp.g_varchar2_table(321) := '61722D2D61692D656E61626C65643A686173282E612D4952522D7365617263682D6669656C642D2D61692D70726F63657373696E6729202E612D4952522D736561726368207B0D0A20206F75746C696E653A206E6F6E652021696D706F7274616E743B0D';
wwv_flow_imp.g_varchar2_table(322) := '0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D736561726368207B0D0A2020626F726465722D77696474683A20766172282D2D612D6669656C642D696E7075742D626F726465722D77696474682C20766172282D';
wwv_flow_imp.g_varchar2_table(323) := '2D752D626F726465722D772D312C2031707829293B0D0A2020626F726465722D7374796C653A20766172282D2D612D6669656C642D696E7075742D626F726465722D7374796C652C20736F6C6964293B0D0A2020626F726465722D636F6C6F723A207661';
wwv_flow_imp.g_varchar2_table(324) := '72282D2D612D6669656C642D696E7075742D73746174652D626F726465722D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D626F726465722D636F6C6F7229293B0D0A2020626F726465722D7261646975733A20766172282D2D612D';
wwv_flow_imp.g_varchar2_table(325) := '6669656C642D696E7075742D626F726465722D7261646975732C20766172282D2D752D7261646975732D78732C20302E31323572656D29293B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D73';
wwv_flow_imp.g_varchar2_table(326) := '746174652D6261636B67726F756E642D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F7229293B0D0A2020706F736974696F6E3A2072656C61746976653B0D0A202070616464696E672D626C6F';
wwv_flow_imp.g_varchar2_table(327) := '636B3A2063616C6328766172282D2D752D73706163652D312C20302E323572656D29202D20766172282D2D75742D6972722D7365617263682D626F726465722D77696474682C20766172282D2D752D626F726465722D772D312C203170782929293B0D0A';
wwv_flow_imp.g_varchar2_table(328) := '202070616464696E672D696E6C696E653A2063616C6328766172282D2D752D73706163652D312C20302E323572656D29202D20766172282D2D75742D6972722D7365617263682D626F726465722D77696474682C20766172282D2D752D626F726465722D';
wwv_flow_imp.g_varchar2_table(329) := '772D312C203170782929293B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D7365617263683A666F6375732C0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D736561726368';
wwv_flow_imp.g_varchar2_table(330) := '3A666F6375732D77697468696E207B0D0A20202D2D612D6669656C642D696E7075742D73746174652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D6261636B67726F756E642D636F6C6F';
wwv_flow_imp.g_varchar2_table(331) := '72293B0D0A20202D2D612D6669656C642D696E7075742D73746174652D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D626F726465722D636F6C6F72293B0D0A20202D2D612D6669656C642D696E70';
wwv_flow_imp.g_varchar2_table(332) := '75742D73746174652D746578742D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D666F6375732D746578742D636F6C6F72293B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D7365617263';
wwv_flow_imp.g_varchar2_table(333) := '683A666F6375732D77697468696E3A6E6F74283A686173282E612D427574746F6E3A666F63757329293A6E6F74283A686173282E612D427574746F6E3A666F6375732D76697369626C652929207B0D0A20206F75746C696E653A20766172282D2D75742D';
wwv_flow_imp.g_varchar2_table(334) := '666F6375732D6F75746C696E652C206175746F20766172282D2D752D626F726465722D772D312C203170782920766172282D2D75742D666F6375732D6F75746C696E652D636F6C6F722C202D7765626B69742D666F6375732D72696E672D636F6C6F7229';
wwv_flow_imp.g_varchar2_table(335) := '293B0D0A20206F75746C696E652D6F66667365743A20766172282D2D75742D666F6375732D6F75746C696E652D6F6666736574293B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D736561726368202E612D42';
wwv_flow_imp.g_varchar2_table(336) := '7574746F6E207B0D0A20202D2D612D627574746F6E2D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C20307078293B0D0A20202D2D612D627574746F6E2D70616464696E672D793A20766172282D2D752D7370616365';
wwv_flow_imp.g_varchar2_table(337) := '2D312C20302E323572656D293B0D0A20202D2D612D627574746F6E2D70616464696E672D783A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A2020626F726465722D7261646975733A20766172282D2D612D627574746F6E2D62';
wwv_flow_imp.g_varchar2_table(338) := '6F726465722D7261646975732C20766172282D2D752D7261646975732D78732C20302E31323572656D29293B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D736561726368202E612D427574746F6E2D2D6E6F';
wwv_flow_imp.g_varchar2_table(339) := '4C6162656C207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D736561726368202E612D4275';
wwv_flow_imp.g_varchar2_table(340) := '74746F6E5B646174612D616374696F6E3D22736561726368225D207B0D0A2020646973706C61793A206E6F6E652021696D706F7274616E743B0D0A7D0D0A2E612D49472D686561646572202E612D546F6F6C6261722D67726F75702D2D73656172636820';
wwv_flow_imp.g_varchar2_table(341) := '2E612D546F6F6C6261722D696E70757454657874207B0D0A20206261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020626F726465722D77696474683A20303B0D0A202070616464696E672D626C6F636B3A20766172282D';
wwv_flow_imp.g_varchar2_table(342) := '2D752D73706163652D312C20302E323572656D293B0D0A202070616464696E672D696E6C696E653A20766172282D2D752D73706163652D305F352C20302E31323572656D293B0D0A20206F75746C696E653A206E6F6E653B0D0A7D0D0A2E742D54726565';
wwv_flow_imp.g_varchar2_table(343) := '4E61762D2D7374796C6541207B0D0A20202D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E61';
wwv_flow_imp.g_varchar2_table(344) := '2D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70207E20756C202E612D54726565566965772D6E6F6465202E612D54726565566965772D726F77207B0D0A2020';
wwv_flow_imp.g_varchar2_table(345) := '626F782D736861646F773A206E6F6E653B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F6465202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70207B0D0A20202D2D612D74';
wwv_flow_imp.g_varchar2_table(346) := '726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D6F766572726964652D636F6C6F722C207472';
wwv_flow_imp.g_varchar2_table(347) := '616E73706172656E74293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F6465202E612D54726565566965772D726F772E69732D73656C65637465642C0D0A2E742D547265654E61762D2D7374796C6541';
wwv_flow_imp.g_varchar2_table(348) := '202E612D54726565566965772D6E6F6465202E69732D63757272656E742D2D746F70202B20756C202E69732D636F6C6C61707369626C65203E202E612D54726565566965772D726F77207B0D0A20202D2D612D74726565766965772D6E6F64652D73656C';
wwv_flow_imp.g_varchar2_table(349) := '65637465642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D6F766572726964652D636F6C6F722C207472616E73706172656E74293B0D0A202062';
wwv_flow_imp.g_varchar2_table(350) := '6F782D736861646F773A20696E73657420766172282D2D75742D70616C657474652D7072696D6172792920766172282D2D752D73697A652D342C20302E323572656D29203020302021696D706F7274616E743B0D0A7D0D0A2E752D52544C202E742D5472';
wwv_flow_imp.g_varchar2_table(351) := '65654E61762D2D7374796C6541202E612D54726565566965772D6E6F6465202E612D54726565566965772D726F772E69732D73656C65637465642C0D0A2E752D52544C202E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E';
wwv_flow_imp.g_varchar2_table(352) := '6F6465202E69732D63757272656E742D2D746F70202B20756C202E69732D636F6C6C61707369626C65203E202E612D54726565566965772D726F77207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D70616C657474652D';
wwv_flow_imp.g_varchar2_table(353) := '7072696D617279292063616C6328766172282D2D752D73697A652D342C20302E323572656D29202A202D3129203020302021696D706F7274616E743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F6465';
wwv_flow_imp.g_varchar2_table(354) := '202E69732D63757272656E742D2D746F70202B20756C202E69732D636F6C6C61707369626C65203E202E612D54726565566965772D726F77207B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D74726565766965772D6E6F64';
wwv_flow_imp.g_varchar2_table(355) := '652D73656C65637465642D6261636B67726F756E642D636F6C6F72293B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D6469616C6F67426F6479207B0D0A20202D2D6A75692D6469616C6F672D636F6E74656E742D70616464696E672D';
wwv_flow_imp.g_varchar2_table(356) := '783A20312E323572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E75692D6469616C6F672D636F6E74656E74207B0D0A202070616464696E672D626C6F636B2D656E643A20312E323572656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D';
wwv_flow_imp.g_varchar2_table(357) := '2D73656C656374436F6C756D6E73202E612D4952522D636F6C756D6E4C6973742D68616E646C65207B0D0A20202D2D612D69636F6E2D73697A653A20312E323572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E75692D6469616C6F672D7469';
wwv_flow_imp.g_varchar2_table(358) := '746C656261722D636C6F7365207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020626F726465722D77696474683A203070783B0D0A2020626F782D736861646F773A20756E73';
wwv_flow_imp.g_varchar2_table(359) := '65743B0D0A7D0D0A2E612D4952522D6469616C6F67202E75692D6469616C6F672D627574746F6E70616E65202E75692D627574746F6E207B0D0A2020626F726465722D77696474683A203070783B0D0A7D0D0A2E612D4952522D6469616C6F67202E7569';
wwv_flow_imp.g_varchar2_table(360) := '2D6469616C6F672D627574746F6E70616E65202E75692D627574746F6E3A6E6F74282E75692D627574746F6E2D2D686F74293A6E6F74282E75692D627574746F6E2D2D64616E67657229207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E';
wwv_flow_imp.g_varchar2_table(361) := '642D636F6C6F723A207472616E73706172656E743B0D0A2020626F782D736861646F773A20756E7365743B0D0A7D0D0A2E612D4952522D6469616C6F672D2D7361766544656661756C74202E612D4952522D726164696F49636F6E4C6973742D6974656D';
wwv_flow_imp.g_varchar2_table(362) := '20696E7075745B747970653D726164696F5D202B206C6162656C2C0D0A2E612D4952522D6469616C6F672D2D6368617274202E612D4952522D726164696F49636F6E4C6973742D6974656D20696E7075745B747970653D726164696F5D202B206C616265';
wwv_flow_imp.g_varchar2_table(363) := '6C2C0D0A2E612D4952522D6469616C6F672D2D646F776E6C6F6164202E612D4952522D726164696F49636F6E4C6973742D6974656D20696E7075745B747970653D726164696F5D202B206C6162656C2C0D0A2E612D4952522D6469616C6F672D2D737562';
wwv_flow_imp.g_varchar2_table(364) := '736372697074696F6E202E612D4952522D726164696F49636F6E4C6973742D6974656D20696E7075745B747970653D726164696F5D202B206C6162656C207B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20302E37357265';
wwv_flow_imp.g_varchar2_table(365) := '6D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D726164696F49636F6E4C6973742D2D686F724974656D73202E612D4952522D726164696F49636F6E4C6973742D6974656D206C6162656C202E612D4952522D726164696F49636F6E';
wwv_flow_imp.g_varchar2_table(366) := '4C6973742D69636F6E207B0D0A2020646973706C61793A20696E6C696E652D666C65783B0D0A2020616C69676E2D6974656D733A2063656E7465723B0D0A20206A7573746966792D636F6E74656E743A2063656E7465723B0D0A2020626C6F636B2D7369';
wwv_flow_imp.g_varchar2_table(367) := '7A653A20312E3572656D3B0D0A2020696E6C696E652D73697A653A20312E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D726164696F49636F6E4C6973742D6974656D206C6162656C207B0D0A20206A7573746966792D63';
wwv_flow_imp.g_varchar2_table(368) := '6F6E74656E743A20756E7365743B0D0A7D0D0A2E612D4952522D6469616C6F67202E752D466F726D2D6C6162656C207B0D0A202070616464696E672D626C6F636B2D656E643A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E752D';
wwv_flow_imp.g_varchar2_table(369) := '466F726D2D696E707574436F6E7461696E65722074657874617265612C0D0A2E612D4952522D6469616C6F67202E752D466F726D2D696E707574436F6E7461696E6572202E617065782D6974656D2D74657874207B0D0A20202D2D612D6669656C642D69';
wwv_flow_imp.g_varchar2_table(370) := '6E7075742D70616464696E672D783A20302E3572656D3B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D2D66696C746572202E612D4952522D6469616C6F';
wwv_flow_imp.g_varchar2_table(371) := '67426F6479202E612D4952522D66696C7465724279436F6C756D6E202E617065782D6974656D2D73656C656374207B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20302E373572656D3B0D0A20202D2D612D6669656C642D';
wwv_flow_imp.g_varchar2_table(372) := '696E7075742D70616464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D2D73656C656374436F6C756D6E73202E612D436F6D707574654469616C6F672D616C69617346696C746572496E707574436F6E7461696E6572';
wwv_flow_imp.g_varchar2_table(373) := '202E617065782D6974656D2D74657874207B0D0A202070616464696E672D626C6F636B3A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E752D466F726D2D696E707574436F6E7461696E657220696E7075743A6E6F74285B747970';
wwv_flow_imp.g_varchar2_table(374) := '653D636865636B626F785D293A6E6F74285B747970653D726164696F5D292C0D0A2E612D4952522D6469616C6F67202E752D466F726D2D696E707574436F6E7461696E65722073656C656374207B0D0A20202D2D612D6669656C642D696E7075742D7061';
wwv_flow_imp.g_varchar2_table(375) := '6464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E752D466F726D2D696E707574436F6E7461696E65722073656C656374207B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20302E35';
wwv_flow_imp.g_varchar2_table(376) := '72656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E617065782D6974656D2D746578743A6E6F74285B747970653D636865636B626F785D293A6E6F74285B747970653D726164696F5D293A686173282B202E612D4952522D627574746F6E2D2D6D';
wwv_flow_imp.g_varchar2_table(377) := '656E7529207B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D6C6F764974656D202E612D427574746F6E2D2D6D656E752C0D0A2E612D49';
wwv_flow_imp.g_varchar2_table(378) := '52522D6469616C6F67202E612D4952522D6C6F764974656D202E612D427574746F6E2D2D636F6C6F725069636B65722C0D0A2E612D4952522D6469616C6F67202E612D4952522D6C6F764974656D202E612D427574746F6E2D2D63616C656E646172207B';
wwv_flow_imp.g_varchar2_table(379) := '0D0A2020626C6F636B2D73697A653A203272656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D2D636F6D7075746174696F6E202E612D436F6D707574654469616C6F672D6F70657261746F72732C0D0A2E612D4952522D6469616C6F672D2D66696C';
wwv_flow_imp.g_varchar2_table(380) := '746572202E612D436F6D707574654469616C6F672D6F70657261746F72732C0D0A2E612D4952522D6469616C6F672D2D73656C656374436F6C756D6E73202E612D436F6D707574654469616C6F672D6F70657261746F7273207B0D0A20202D2D612D6669';
wwv_flow_imp.g_varchar2_table(381) := '656C642D696E7075742D70616464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D2D736F7274202E612D4952522D6469616C6F67426F6479202E612D4952522D736F72744469616C6F67526F77202E617065782D6974';
wwv_flow_imp.g_varchar2_table(382) := '656D2D73656C6563742C0D0A2E612D4952522D6469616C6F672D2D67726F75704279536F7274202E612D4952522D6469616C6F67426F6479202E612D4952522D736F72744469616C6F67526F77202E617065782D6974656D2D73656C6563742C0D0A2E61';
wwv_flow_imp.g_varchar2_table(383) := '2D4952522D6469616C6F672D2D7069766F74536F7274202E612D4952522D6469616C6F67426F6479202E612D4952522D736F72744469616C6F67526F77202E617065782D6974656D2D73656C656374207B0D0A20202D2D612D6669656C642D696E707574';
wwv_flow_imp.g_varchar2_table(384) := '2D70616464696E672D793A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D627574746F6E5B636C6173732A3D2220612D4952522D627574746F6E2D2D72656D6F7665225D207B0D0A20206D617267696E2D626C6F63';
wwv_flow_imp.g_varchar2_table(385) := '6B2D656E643A20302E31323572656D3B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D636F6E74726F6C427265616B526F772C0D0A2E612D4952522D6469616C6F67202E612D4952522D67726F7570427946756E6374696F6E526F772C';
wwv_flow_imp.g_varchar2_table(386) := '0D0A2E612D4952522D6469616C6F67202E612D4952522D7069766F7446756E6374696F6E526F77207B0D0A2020616C69676E2D6974656D733A20756E7365743B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D636F6E74726F6C427265';
wwv_flow_imp.g_varchar2_table(387) := '616B526F77202E752D466F726D2D6669656C64436F6E7461696E65722C0D0A2E612D4952522D6469616C6F67202E612D4952522D67726F7570427946756E6374696F6E526F77202E752D466F726D2D6669656C64436F6E7461696E65722C0D0A2E612D49';
wwv_flow_imp.g_varchar2_table(388) := '52522D6469616C6F67202E612D4952522D7069766F7446756E6374696F6E526F77202E752D466F726D2D6669656C64436F6E7461696E6572207B0D0A2020626C6F636B2D73697A653A20313030253B0D0A7D0D0A2E612D4952522D6469616C6F67202E61';
wwv_flow_imp.g_varchar2_table(389) := '2D4952522D636F6E74726F6C427265616B526F77202E752D466F726D2D696E707574436F6E7461696E65722C0D0A2E612D4952522D6469616C6F67202E612D4952522D67726F7570427946756E6374696F6E526F77202E752D466F726D2D696E70757443';
wwv_flow_imp.g_varchar2_table(390) := '6F6E7461696E65722C0D0A2E612D4952522D6469616C6F67202E612D4952522D7069766F7446756E6374696F6E526F77202E752D466F726D2D696E707574436F6E7461696E6572207B0D0A2020616C69676E2D636F6E74656E743A2063656E7465723B0D';
wwv_flow_imp.g_varchar2_table(391) := '0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D636F6E74726F6C427265616B526F77202E612D4952522D6469616C6F67436F6C2D2D72656D6F76652C0D0A2E612D4952522D6469616C6F67202E612D4952522D67726F7570427946756E63';
wwv_flow_imp.g_varchar2_table(392) := '74696F6E526F77202E612D4952522D6469616C6F67436F6C2D2D72656D6F76652C0D0A2E612D4952522D6469616C6F67202E612D4952522D7069766F7446756E6374696F6E526F77202E612D4952522D6469616C6F67436F6C2D2D72656D6F7665207B0D';
wwv_flow_imp.g_varchar2_table(393) := '0A2020616C69676E2D636F6E74656E743A20666C65782D656E643B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D627574746F6E2D2D72656D6F76655069766F7446756E6374696F6E207B0D0A2020616C69676E2D73656C663A20666C';
wwv_flow_imp.g_varchar2_table(394) := '65782D656E643B0D0A7D0D0A2E612D4952522D6469616C6F67202E612D4952522D627574746F6E2D2D616464207B0D0A202070616464696E672D626C6F636B3A20302E3572656D3B0D0A7D0D0A2E612D4952522D6469616C6F672D2D67726F7570427920';
wwv_flow_imp.g_varchar2_table(395) := '2E612D4952522D7069766F744C61796F75742C0D0A2E612D4952522D6469616C6F672D2D7069766F74202E612D4952522D7069766F744C61796F7574207B0D0A20206761703A203172656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70696C';
wwv_flow_imp.g_varchar2_table(396) := '6C61722D6461726B2D6261636B67726F756E642D636F6C6F723A20233035333234323B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70696C6C61722D6461726B2D6261636B67726F756E642D636F6C6F723A20233035333234323B0D0A7D0D0A3A';
wwv_flow_imp.g_varchar2_table(397) := '726F6F74207B0D0A20202D2D75742D70616C657474652D7072696D6172793A20233030363838633B0D0A20202D2D75742D70616C657474652D7072696D6172792D636F6E74726173743A20236666663B0D0A20202D2D75742D70616C657474652D707269';
wwv_flow_imp.g_varchar2_table(398) := '6D6172792D73686164653A20234534463146373B0D0A20202D2D75742D70616C657474652D7072696D6172792D746578743A20766172282D2D612D70616C657474652D7072696D617279293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D6C696E';
wwv_flow_imp.g_varchar2_table(399) := '6B2D746578742D636F6C6F723A20233331356639653B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D666F6375732D6F75746C696E652D636F6C6F723A20233030363838633B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D636F6D706F6E65';
wwv_flow_imp.g_varchar2_table(400) := '6E742D626F726465722D7261646975733A20302E323572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D6865616465722D6261636B67726F756E642D636F6C6F723A20233330324432413B0D0A20202D2D75742D6865616465722D74657874';
wwv_flow_imp.g_varchar2_table(401) := '2D636F6C6F723A20236666663B0D0A20202D2D75742D6865616465722D626F726465722D636F6C6F723A2072676261283235352C203235352C203235352C20302E3132293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D6261636B67';
wwv_flow_imp.g_varchar2_table(402) := '726F756E642D636F6C6F723A20236666663B0D0A20202D2D75742D626F64792D746578742D636F6C6F723A20233136313531333B0D0A20202D2D75742D666F6F7465722D626F726465722D636F6C6F723A20726762612832322C2032312C2031392C2030';
wwv_flow_imp.g_varchar2_table(403) := '2E3132293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D616374696F6E732D6261636B67726F756E642D636F6C6F723A20234642463946383B0D0A20202D2D75742D626F64792D616374696F6E732D746578742D636F6C6F723A2072';
wwv_flow_imp.g_varchar2_table(404) := '6762612832322C2032312C2031392C20302E37293B0D0A20202D2D75742D626F64792D616374696F6E73746F67676C652D6261636B67726F756E642D636F6C6F723A20234642463946383B0D0A20202D2D75742D626F64792D616374696F6E73746F6767';
wwv_flow_imp.g_varchar2_table(405) := '6C652D686F7665722D6261636B67726F756E642D636F6C6F723A20236538646464383B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D7469746C652D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D75742D62';
wwv_flow_imp.g_varchar2_table(406) := '6F64792D7469746C652D746578742D636F6C6F723A20233136313531333B0D0A20202D2D75742D626F64792D7469746C652D626F726465722D636F6C6F723A20726762612832322C2032312C2031392C20302E3132293B0D0A20202D2D75742D62726561';
wwv_flow_imp.g_varchar2_table(407) := '646372756D622D6974656D2D746578742D636F6C6F723A20726762612832322C2032312C2031392C20302E37293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D736964656261722D6261636B67726F756E642D636F6C6F723A202346';
wwv_flow_imp.g_varchar2_table(408) := '42463946383B0D0A20202D2D75742D626F64792D736964656261722D746578742D636F6C6F723A20233136313531333B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D6E61762D6261636B67726F756E642D636F6C6F723A2023333032';
wwv_flow_imp.g_varchar2_table(409) := '4432413B0D0A20202D2D75742D626F64792D6E61762D746578742D636F6C6F723A20236666663B0D0A20202D2D75742D626F64792D6E61762D7363726F6C6C6261722D7468756D622D6261636B67726F756E642D636F6C6F723A2072676261283235352C';
wwv_flow_imp.g_varchar2_table(410) := '203235352C203235352C20302E32293B0D0A20202D2D75742D626F64792D6E61762D7363726F6C6C6261722D747261636B2D6261636B67726F756E642D636F6C6F723A20233330324432413B0D0A20202D2D75742D6E6176746162732D6261636B67726F';
wwv_flow_imp.g_varchar2_table(411) := '756E642D636F6C6F723A20233330324432413B0D0A20202D2D75742D6E6176746162732D746578742D636F6C6F723A20236666663B0D0A20202D2D75742D6E6176746162732D6974656D2D626F726465722D636F6C6F723A2072676261283235352C2032';
wwv_flow_imp.g_varchar2_table(412) := '35352C203235352C20302E31293B0D0A20202D2D75742D6E6176746162732D6974656D2D6163746976652D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038293B0D0A20202D2D75742D6E617674';
wwv_flow_imp.g_varchar2_table(413) := '6162732D6974656D2D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D6E6176746162732D6974656D2D6163746976652D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D75742D6865616465722D6D656E75';
wwv_flow_imp.g_varchar2_table(414) := '6261722D6261636B67726F756E642D636F6C6F723A20233330324432413B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D746578742D636F6C6F723A20236666663B0D0A20202D2D75742D6865616465722D6D656E756261722D';
wwv_flow_imp.g_varchar2_table(415) := '6974656D2D63757272656E742D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038293B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D63757272656E742D746578742D63';
wwv_flow_imp.g_varchar2_table(416) := '6F6C6F723A20236666663B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D6865616465722D6D656E756261722D6974656D2D63757272656E74';
wwv_flow_imp.g_varchar2_table(417) := '2D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D686F7665722D746578742D636F6C6F723A20766172282D2D75742D6865616465722D6D656E756261722D6974656D2D6375727265';
wwv_flow_imp.g_varchar2_table(418) := '6E742D746578742D636F6C6F72293B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D626F726465722D636F6C6F723A2072676261283235352C203235352C203235352C20302E31293B0D0A20202D2D75742D6865616465722D6D';
wwv_flow_imp.g_varchar2_table(419) := '656E756261722D6974656D2D73706C69742D69636F6E2D636F6C6F723A20236666663B0D0A20202D2D75742D6865616465722D6D656E756261722D6974656D2D73706C69742D626F726465722D636F6C6F723A2072676261283235352C203235352C2032';
wwv_flow_imp.g_varchar2_table(420) := '35352C20302E31293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038293B0D0A2020';
wwv_flow_imp.g_varchar2_table(421) := '2D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D6F766572726964652D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038293B0D0A20202D2D612D74726565766965772D6E6F64';
wwv_flow_imp.g_varchar2_table(422) := '652D73656C65637465642D746578742D636F6C6F723A20236666663B0D0A20202D2D612D74726565766965772D6E6F64652D666F63757365642D6261636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038';
wwv_flow_imp.g_varchar2_table(423) := '293B0D0A20202D2D612D74726565766965772D6E6F64652D666F63757365642D746578742D636F6C6F723A20236666663B0D0A7D0D0A2E742D426F64792D6D61696E207B0D0A20202D2D612D74726565766965772D6E6F64652D73656C65637465642D62';
wwv_flow_imp.g_varchar2_table(424) := '61636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D612D74726565766965772D6E6F64652D666F63757365642D736861646F773A20696E7365742030203020302031707820233030363838633B0D0A20202D2D612D7472656576';
wwv_flow_imp.g_varchar2_table(425) := '6965772D6E6F64652D666F63757365642D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D74726565766965772D6E6F64652D73656C65637465642D69636F6E2D636F6C6F723A20696E';
wwv_flow_imp.g_varchar2_table(426) := '68657269743B0D0A20202D2D612D74726565766965772D6E6F64652D69636F6E2D636F6C6F723A20696E68657269743B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D74726565766965772D62616467652D6261636B67726F756E642D636F6C6F72';
wwv_flow_imp.g_varchar2_table(427) := '3A20233030363838633B0D0A20202D2D75742D74726565766965772D62616467652D746578742D636F6C6F723A20236666663B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D6D656E752D6261636B67726F756E642D636F6C6F723A20236666663B0D';
wwv_flow_imp.g_varchar2_table(428) := '0A20202D2D612D6D656E752D746578742D636F6C6F723A20233136313531333B0D0A20202D2D612D6D656E752D64656661756C742D746578742D636F6C6F723A20766172282D2D612D6D656E752D746578742D636F6C6F72293B0D0A20202D2D612D6D65';
wwv_flow_imp.g_varchar2_table(429) := '6E752D616363656C2D746578742D636F6C6F723A20766172282D2D612D6D656E752D746578742D636F6C6F72293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D6D656E752D666F63757365642D6261636B67726F756E642D636F6C6F723A20726762';
wwv_flow_imp.g_varchar2_table(430) := '612832322C2032312C2031392C20302E3038293B0D0A20202D2D612D6D656E752D666F63757365642D746578742D636F6C6F723A20233136313531333B0D0A20202D2D612D6D656E752D666F63757365642D616363656C2D746578742D636F6C6F723A20';
wwv_flow_imp.g_varchar2_table(431) := '766172282D2D612D6D656E752D666F63757365642D746578742D636F6C6F72293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D626173652D666F6E742D66616D696C793A202D6170706C652D73797374656D2C20426C696E6B4D616353797374656D';
wwv_flow_imp.g_varchar2_table(432) := '466F6E742C20275365676F65205549272C20526F626F746F2C204F787967656E2C205562756E74752C2043616E746172656C6C2C2027466972612053616E73272C202744726F69642053616E73272C202748656C766574696361204E657565272C207361';
wwv_flow_imp.g_varchar2_table(433) := '6E732D73657269663B0D0A20202D2D612D626173652D666F6E742D7765696768742D73656D69626F6C643A203530303B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D726567696F6E2D6865616465722D6261636B67726F756E642D636F6C6F723A';
wwv_flow_imp.g_varchar2_table(434) := '20236666663B0D0A20202D2D75742D726567696F6E2D6865616465722D746578742D636F6C6F723A20233136313531333B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D726567696F6E2D6261636B67726F756E642D636F6C6F723A20236666663B';
wwv_flow_imp.g_varchar2_table(435) := '0D0A20202D2D75742D726567696F6E2D746578742D636F6C6F723A20233136313531333B0D0A20202D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D75742D77697A6172642D686561646572';
wwv_flow_imp.g_varchar2_table(436) := '2D6261636B67726F756E642D636F6C6F723A20236661666166613B0D0A20202D2D75742D7265706F72742D63656C6C2D626F726465722D636F6C6F723A20236536653665363B0D0A20202D2D75742D7265706F72742D63656C6C2D686F7665722D626163';
wwv_flow_imp.g_varchar2_table(437) := '6B67726F756E642D636F6C6F723A20236661666166613B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70616C657474652D7072696D6172792D616C743A20233232374539453B0D0A20202D2D75742D70616C657474652D7072696D6172792D616C';
wwv_flow_imp.g_varchar2_table(438) := '742D636F6E74726173743A20236666663B0D0A20202D2D75742D70616C657474652D7072696D6172792D616C742D73686164653A20234534463146373B0D0A20202D2D75742D70616C657474652D7072696D6172792D616C742D746578743A2023323237';
wwv_flow_imp.g_varchar2_table(439) := '4539453B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70616C657474652D737563636573733A20233433364231443B0D0A20202D2D75742D70616C657474652D737563636573732D636F6E74726173743A20234646463B0D0A20202D2D75742D70';
wwv_flow_imp.g_varchar2_table(440) := '616C657474652D737563636573732D73686164653A20234534463544333B0D0A20202D2D75742D70616C657474652D737563636573732D746578743A20233433364231443B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70616C657474652D696E';
wwv_flow_imp.g_varchar2_table(441) := '666F3A20233232374539453B0D0A20202D2D75742D70616C657474652D696E666F2D636F6E74726173743A20234646463B0D0A20202D2D75742D70616C657474652D696E666F2D73686164653A20234534463146373B0D0A20202D2D75742D70616C6574';
wwv_flow_imp.g_varchar2_table(442) := '74652D696E666F2D746578743A20233232374539453B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D70616C657474652D7761726E696E673A20233846353230413B0D0A20202D2D75742D70616C657474652D7761726E696E672D636F6E74726173';
wwv_flow_imp.g_varchar2_table(443) := '743A20236666663B0D0A20202D2D75742D70616C657474652D7761726E696E672D73686164653A20234643454444433B0D0A20202D2D75742D70616C657474652D7761726E696E672D746578743A20233846353230413B0D0A7D0D0A3A726F6F74207B0D';
wwv_flow_imp.g_varchar2_table(444) := '0A20202D2D75742D70616C657474652D64616E6765723A20234233333131463B0D0A20202D2D75742D70616C657474652D64616E6765722D636F6E74726173743A20234646463B0D0A20202D2D75742D70616C657474652D64616E6765722D7368616465';
wwv_flow_imp.g_varchar2_table(445) := '3A20234646454245383B0D0A20202D2D75742D70616C657474652D64616E6765722D746578743A20234233333131463B0D0A7D0D0A3A726F6F74207B0D0A20202D2D752D636F6C6F722D313A20233134323633663B0D0A20202D2D752D636F6C6F722D31';
wwv_flow_imp.g_varchar2_table(446) := '2D636F6E74726173743A20236666666666663B0D0A20202D2D752D636F6C6F722D323A20233137383335633B0D0A20202D2D752D636F6C6F722D322D636F6E74726173743A20236666666666663B0D0A20202D2D752D636F6C6F722D333A202366666666';
wwv_flow_imp.g_varchar2_table(447) := '66663B0D0A20202D2D752D636F6C6F722D332D636F6E74726173743A20233030303030303B0D0A20202D2D752D636F6C6F722D343A20233445343133373B0D0A20202D2D752D636F6C6F722D342D636F6E74726173743A20236666663B0D0A20202D2D75';
wwv_flow_imp.g_varchar2_table(448) := '2D636F6C6F722D353A20234130433938433B0D0A20202D2D752D636F6C6F722D352D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D363A20234234373238323B0D0A20202D2D752D636F6C6F722D362D636F6E74726173743A20';
wwv_flow_imp.g_varchar2_table(449) := '236666663B0D0A20202D2D752D636F6C6F722D373A20233833343031453B0D0A20202D2D752D636F6C6F722D372D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D383A20233945374643433B0D0A20202D2D752D636F6C6F722D';
wwv_flow_imp.g_varchar2_table(450) := '382D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D393A20234642433236413B0D0A20202D2D752D636F6C6F722D392D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D31303A20233538333136453B0D';
wwv_flow_imp.g_varchar2_table(451) := '0A20202D2D752D636F6C6F722D31302D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D31313A20233546413242413B0D0A20202D2D752D636F6C6F722D31312D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C';
wwv_flow_imp.g_varchar2_table(452) := '6F722D31323A20233331374134353B0D0A20202D2D752D636F6C6F722D31322D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D31333A20234334363231303B0D0A20202D2D752D636F6C6F722D31332D636F6E74726173743A20';
wwv_flow_imp.g_varchar2_table(453) := '236666663B0D0A20202D2D752D636F6C6F722D31343A20233343363437383B0D0A20202D2D752D636F6C6F722D31342D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D31353A20233738393236323B0D0A20202D2D752D636F6C';
wwv_flow_imp.g_varchar2_table(454) := '6F722D31352D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D31363A20233332383238623B0D0A20202D2D752D636F6C6F722D31362D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D31373A20236633';
wwv_flow_imp.g_varchar2_table(455) := '616435633B0D0A20202D2D752D636F6C6F722D31372D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D31383A20236164646264393B0D0A20202D2D752D636F6C6F722D31382D636F6E74726173743A20233030303B0D0A20202D';
wwv_flow_imp.g_varchar2_table(456) := '2D752D636F6C6F722D31393A20233664356234643B0D0A20202D2D752D636F6C6F722D31392D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D32303A20236564663565393B0D0A20202D2D752D636F6C6F722D32302D636F6E74';
wwv_flow_imp.g_varchar2_table(457) := '726173743A20233030303B0D0A20202D2D752D636F6C6F722D32313A20236464626663363B0D0A20202D2D752D636F6C6F722D32312D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D32323A20236237356132613B0D0A20202D';
wwv_flow_imp.g_varchar2_table(458) := '2D752D636F6C6F722D32322D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D32333A20236536646566323B0D0A20202D2D752D636F6C6F722D32332D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D32';
wwv_flow_imp.g_varchar2_table(459) := '343A20236666666266353B0D0A20202D2D752D636F6C6F722D32342D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D32353A20233762343539613B0D0A20202D2D752D636F6C6F722D32352D636F6E74726173743A2023666666';
wwv_flow_imp.g_varchar2_table(460) := '3B0D0A20202D2D752D636F6C6F722D32363A20236165643064633B0D0A20202D2D752D636F6C6F722D32362D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D32373A20233435616236313B0D0A20202D2D752D636F6C6F722D32';
wwv_flow_imp.g_varchar2_table(461) := '372D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D32383A20236566386333613B0D0A20202D2D752D636F6C6F722D32382D636F6E74726173743A20233030303B0D0A20202D2D752D636F6C6F722D32393A2023353438636138';
wwv_flow_imp.g_varchar2_table(462) := '3B0D0A20202D2D752D636F6C6F722D32392D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33303A20236139626239613B0D0A20202D2D752D636F6C6F722D33302D636F6E74726173743A20233030303B0D0A20202D2D752D63';
wwv_flow_imp.g_varchar2_table(463) := '6F6C6F722D33313A20233136333833623B0D0A20202D2D752D636F6C6F722D33312D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33323A20233835346330613B0D0A20202D2D752D636F6C6F722D33322D636F6E7472617374';
wwv_flow_imp.g_varchar2_table(464) := '3A20236666663B0D0A20202D2D752D636F6C6F722D33333A20233333373537323B0D0A20202D2D752D636F6C6F722D33332D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33343A20233266323732313B0D0A20202D2D752D63';
wwv_flow_imp.g_varchar2_table(465) := '6F6C6F722D33342D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33353A20233561386234313B0D0A20202D2D752D636F6C6F722D33352D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33363A2023';
wwv_flow_imp.g_varchar2_table(466) := '3733336434613B0D0A20202D2D752D636F6C6F722D33362D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33373A20233466323631323B0D0A20202D2D752D636F6C6F722D33372D636F6E74726173743A20236666663B0D0A20';
wwv_flow_imp.g_varchar2_table(467) := '202D2D752D636F6C6F722D33383A20233562333938653B0D0A20202D2D752D636F6C6F722D33382D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D33393A20236431383130363B0D0A20202D2D752D636F6C6F722D33392D636F';
wwv_flow_imp.g_varchar2_table(468) := '6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D34303A20233335316434323B0D0A20202D2D752D636F6C6F722D34302D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D34313A20233333363437363B0D0A20';
wwv_flow_imp.g_varchar2_table(469) := '202D2D752D636F6C6F722D34312D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D34323A20233164343932393B0D0A20202D2D752D636F6C6F722D34322D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F72';
wwv_flow_imp.g_varchar2_table(470) := '2D34333A20233736336230613B0D0A20202D2D752D636F6C6F722D34332D636F6E74726173743A20236666663B0D0A20202D2D752D636F6C6F722D34343A20233234336334383B0D0A20202D2D752D636F6C6F722D34342D636F6E74726173743A202366';
wwv_flow_imp.g_varchar2_table(471) := '66663B0D0A20202D2D752D636F6C6F722D34353A20233438353833623B0D0A20202D2D752D636F6C6F722D34352D636F6E74726173743A20236666663B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D627574746F6E2D626F726465722D7261646975';
wwv_flow_imp.g_varchar2_table(472) := '733A20302E323572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20726762612832322C2032312C2031392C20302E3038293B0D0A20202D2D612D627574746F6E2D746578742D63';
wwv_flow_imp.g_varchar2_table(473) := '6F6C6F723A20233136313531333B0D0A20202D2D612D627574746F6E2D636F756E742D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D612D627574746F6E2D636F756E742D746578742D636F6C6F723A20236666663B0D';
wwv_flow_imp.g_varchar2_table(474) := '0A7D0D0A3A726F6F74207B0D0A20202D2D75742D6669656C642D6C6162656C2D746578742D636F6C6F723A20233136313531333B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D6669656C642D696E7075742D626F726465722D7261646975733A2030';
wwv_flow_imp.g_varchar2_table(475) := '2E323572656D3B0D0A20202D2D612D66696C6564726F702D626F726465722D7261646975733A20302E323572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F723A20236666';
wwv_flow_imp.g_varchar2_table(476) := '663B0D0A20202D2D612D6669656C642D696E7075742D746578742D636F6C6F723A20233136313531333B0D0A20202D2D612D6669656C642D696E7075742D626F726465722D636F6C6F723A20726762612832322C2032312C2031392C20302E35293B0D0A';
wwv_flow_imp.g_varchar2_table(477) := '20202D2D612D6669656C642D696E7075742D686F7665722D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D6669656C642D696E7075742D666F6375732D6261636B67726F756E642D636F6C6F723A20236666663B0D0A2020';
wwv_flow_imp.g_varchar2_table(478) := '2D2D612D6669656C642D696E7075742D666F6375732D626F726465722D636F6C6F723A20233030363838633B0D0A20202D2D75742D6669656C642D696E7075742D666F6375732D69636F6E2D636F6C6F723A20233030363838633B0D0A20202D2D75742D';
wwv_flow_imp.g_varchar2_table(479) := '6669656C642D666C2D696E7075742D666F6375732D69636F6E2D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D75742D6669656C642D666C2D696E7075742D666F6375732D69636F6E2D636F6C6F723A20236666666666';
wwv_flow_imp.g_varchar2_table(480) := '663B0D0A20202D2D612D636865636B626F782D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D636865636B626F782D626F726465722D636F6C6F723A20726762612832322C2032312C2031392C20302E35293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(481) := '2D612D636865636B626F782D746578742D636F6C6F723A20236666666666663B0D0A20202D2D612D636865636B626F782D636865636B65642D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D612D636865636B626F782D';
wwv_flow_imp.g_varchar2_table(482) := '636865636B65642D746578742D636F6C6F723A20236666666666663B0D0A20202D2D612D636865636B626F782D686F7665722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3035293B0D0A7D0D0A3A726F6F7420';
wwv_flow_imp.g_varchar2_table(483) := '7B0D0A20202D2D612D67762D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D67762D63656C6C2D626F726465722D636F6C6F723A20236536653665363B0D0A20202D2D612D67762D6865616465722D63656C6C2D626F7264';
wwv_flow_imp.g_varchar2_table(484) := '65722D636F6C6F723A20236536653665363B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D746578742D636F6C6F723A20233236323632363B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C';
wwv_flow_imp.g_varchar2_table(485) := '6C2D6C6162656C2D6261636B67726F756E642D636F6C6F723A20236666663B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D6865616465722D6865696768743A20332E3572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D6E61762D77';
wwv_flow_imp.g_varchar2_table(486) := '696474683A20313572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D616374696F6E732D77696474683A2031322E3572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D736964656261722D7769647468';
wwv_flow_imp.g_varchar2_table(487) := '3A20313572656D3B0D0A7D0D0A3A726F6F74207B0D0A20202D2D75742D626F64792D636F6E74656E742D6D61782D77696474683A20313030253B0D0A7D0D0A2E742D427574746F6E2D2D686561646572207B0D0A20202D2D612D627574746F6E2D626163';
wwv_flow_imp.g_varchar2_table(488) := '6B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20696E697469616C3B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A207472616E7370617265';
wwv_flow_imp.g_varchar2_table(489) := '6E743B0D0A20202D2D612D627574746F6E2D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D627574';
wwv_flow_imp.g_varchar2_table(490) := '746F6E2D686F7665722D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3135293B0D0A2020';
wwv_flow_imp.g_varchar2_table(491) := '2D2D612D627574746F6E2D6163746976652D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6163746976652D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D666F6375732D';
wwv_flow_imp.g_varchar2_table(492) := '6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F72293B0D0A7D0D0A2E742D427574746F6E2D2D6865616465722E69732D616374697665207B0D0A20202D2D612D627574746F6E2D';
wwv_flow_imp.g_varchar2_table(493) := '6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E3235293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E303735293B';
wwv_flow_imp.g_varchar2_table(494) := '0D0A20202D2D612D627574746F6E2D736861646F773A20302032707820347078202D337078207267626128302C20302C20302C20302E31293B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A2072676261';
wwv_flow_imp.g_varchar2_table(495) := '2834392C2034372C2034332C20302E3038293B0D0A20202D2D612D627574746F6E2D686F7665722D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E303735293B0D0A20202D2D612D627574746F6E2D686F7665722D73686164';
wwv_flow_imp.g_varchar2_table(496) := '6F773A20302032707820347078202D327078207267626128302C20302C20302C20302E31293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20236536653665363B0D0A20202D2D612D627574746F6E';
wwv_flow_imp.g_varchar2_table(497) := '2D6163746976652D736861646F773A20302032707820327078202D317078207267626128302C20302C20302C20302E31352920696E7365743B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A2076617228';
wwv_flow_imp.g_varchar2_table(498) := '2D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D626F726465722D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A7D0D';
wwv_flow_imp.g_varchar2_table(499) := '0A2E742D427574746F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D747970652D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D747970652D736861646F773A206E6F';
wwv_flow_imp.g_varchar2_table(500) := '6E653B0D0A7D0D0A2E742D427574746F6E2D2D6C696E6B207B0D0A2020626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20206261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020626F782D736861';
wwv_flow_imp.g_varchar2_table(501) := '646F773A206E6F6E653B0D0A7D0D0A2E742D427574746F6E2D2D6E6F55492C0D0A2E742D427574746F6E2D2D6E6F55493A686F7665722C0D0A2E742D427574746F6E2D2D6E6F55493A6163746976652C0D0A2E612D427574746F6E2D2D6E6F55492C0D0A';
wwv_flow_imp.g_varchar2_table(502) := '2E612D427574746F6E2D2D6E6F55493A686F7665722C0D0A2E612D427574746F6E2D2D6E6F55493A616374697665207B0D0A20202D2D612D627574746F6E2D747970652D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D74797065';
wwv_flow_imp.g_varchar2_table(503) := '2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D747970652D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D747970652D746578';
wwv_flow_imp.g_varchar2_table(504) := '742D636F6C6F723A20696E68657269743B0D0A2020636F6C6F723A20696E68657269743B0D0A20206261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020746578742D736861646F773A206E6F6E653B0D0A7D0D0A2E742D';
wwv_flow_imp.g_varchar2_table(505) := '427574746F6E2D2D686F742C0D0A2E612D427574746F6E2D2D686F742C0D0A2E75692D627574746F6E2D2D686F742C0D0A2E612D43617264566965772D627574746F6E2D2D686F742C0D0A2E617065782D627574746F6E2D67726F757020696E7075743A';
wwv_flow_imp.g_varchar2_table(506) := '636865636B6564202B206C6162656C2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D726164696F427574746F6E47726F7570202E617065782D6974656D2D67726F75702D2D726320696E7075743A636865636B6564202B206C616265';
wwv_flow_imp.g_varchar2_table(507) := '6C207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20233136313531333B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20236566656565633B0D0A20202D2D612D627574746F6E2D686F7665722D';
wwv_flow_imp.g_varchar2_table(508) := '6261636B67726F756E642D636F6C6F723A20233331326632623B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E';
wwv_flow_imp.g_varchar2_table(509) := '2D6163746976652D6261636B67726F756E642D636F6C6F723A20233038303830373B0D0A20202D2D612D627574746F6E2D6163746976652D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F7229';
wwv_flow_imp.g_varchar2_table(510) := '3B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D';
wwv_flow_imp.g_varchar2_table(511) := '746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A7D0D0A2E742D427574746F6E2D2D686F742E742D427574746F6E2D2D73696D706C652C0D0A2E612D427574746F6E2D2D686F742E74';
wwv_flow_imp.g_varchar2_table(512) := '2D427574746F6E2D2D73696D706C652C0D0A2E75692D627574746F6E2D2D686F742E742D427574746F6E2D2D73696D706C652C0D0A2E612D43617264566965772D627574746F6E2D2D686F742E742D427574746F6E2D2D73696D706C652C0D0A2E617065';
wwv_flow_imp.g_varchar2_table(513) := '782D627574746F6E2D67726F757020696E7075743A636865636B6564202B206C6162656C2E742D427574746F6E2D2D73696D706C652C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D726164696F427574746F6E47726F7570202E6170';
wwv_flow_imp.g_varchar2_table(514) := '65782D6974656D2D67726F75702D2D726320696E7075743A636865636B6564202B206C6162656C2E742D427574746F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A20233136313531333B0D0A20202D';
wwv_flow_imp.g_varchar2_table(515) := '2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233436343333633B0D0A20202D2D612D627574746F6E2D686F7665722D74657874';
wwv_flow_imp.g_varchar2_table(516) := '2D636F6C6F723A20236566656565633B0D0A7D0D0A2E742D427574746F6E2D2D686F742E742D427574746F6E2D2D6C696E6B2C0D0A2E612D427574746F6E2D2D686F742E742D427574746F6E2D2D6C696E6B2C0D0A2E75692D627574746F6E2D2D686F74';
wwv_flow_imp.g_varchar2_table(517) := '2E742D427574746F6E2D2D6C696E6B2C0D0A2E612D43617264566965772D627574746F6E2D2D686F742E742D427574746F6E2D2D6C696E6B2C0D0A2E617065782D627574746F6E2D67726F757020696E7075743A636865636B6564202B206C6162656C2E';
wwv_flow_imp.g_varchar2_table(518) := '742D427574746F6E2D2D6C696E6B2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D726164696F427574746F6E47726F7570202E617065782D6974656D2D67726F75702D2D726320696E7075743A636865636B6564202B206C6162656C';
wwv_flow_imp.g_varchar2_table(519) := '2E742D427574746F6E2D2D6C696E6B207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E7370617265';
wwv_flow_imp.g_varchar2_table(520) := '6E743B0D0A20202D2D612D627574746F6E2D626F782D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233436343333633B0D0A7D0D0A2E742D427574746F6E2D2D686F742E742D427574746F6E2D2D';
wwv_flow_imp.g_varchar2_table(521) := '6E6F55492C0D0A2E612D427574746F6E2D2D686F742E742D427574746F6E2D2D6E6F55492C0D0A2E75692D627574746F6E2D2D686F742E742D427574746F6E2D2D6E6F55492C0D0A2E612D43617264566965772D627574746F6E2D2D686F742E742D4275';
wwv_flow_imp.g_varchar2_table(522) := '74746F6E2D2D6E6F55492C0D0A2E617065782D627574746F6E2D67726F757020696E7075743A636865636B6564202B206C6162656C2E742D427574746F6E2D2D6E6F55492C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D726164696F';
wwv_flow_imp.g_varchar2_table(523) := '427574746F6E47726F7570202E617065782D6974656D2D67726F75702D2D726320696E7075743A636865636B6564202B206C6162656C2E742D427574746F6E2D2D6E6F55492C0D0A2E742D427574746F6E2D2D686F742E612D427574746F6E2D2D6E6F55';
wwv_flow_imp.g_varchar2_table(524) := '492C0D0A2E612D427574746F6E2D2D686F742E612D427574746F6E2D2D6E6F55492C0D0A2E75692D627574746F6E2D2D686F742E612D427574746F6E2D2D6E6F55492C0D0A2E612D43617264566965772D627574746F6E2D2D686F742E612D427574746F';
wwv_flow_imp.g_varchar2_table(525) := '6E2D2D6E6F55492C0D0A2E617065782D627574746F6E2D67726F757020696E7075743A636865636B6564202B206C6162656C2E612D427574746F6E2D2D6E6F55492C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D726164696F427574';
wwv_flow_imp.g_varchar2_table(526) := '746F6E47726F7570202E617065782D6974656D2D67726F75702D2D726320696E7075743A636865636B6564202B206C6162656C2E612D427574746F6E2D2D6E6F5549207B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A202334363433';
wwv_flow_imp.g_varchar2_table(527) := '33633B0D0A2020636F6C6F723A20233436343333633B0D0A7D0D0A2E742D427574746F6E2D2D7761726E696E67207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20233846353230413B0D0A20202D2D612D62757474';
wwv_flow_imp.g_varchar2_table(528) := '6F6E2D746578742D636F6C6F723A20236666663B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20236266366430643B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20';
wwv_flow_imp.g_varchar2_table(529) := '766172282D2D612D627574746F6E2D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20233737343430383B0D0A20202D2D612D627574746F6E2D6163746976652D746578';
wwv_flow_imp.g_varchar2_table(530) := '742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665';
wwv_flow_imp.g_varchar2_table(531) := '722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A7D0D0A2E742D427574746F6E';
wwv_flow_imp.g_varchar2_table(532) := '2D2D7761726E696E672E742D427574746F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A20233846353230413B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472';
wwv_flow_imp.g_varchar2_table(533) := '616E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20236261396337383B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20236666663B0D0A7D0D0A2E742D427574746F6E2D2D77';
wwv_flow_imp.g_varchar2_table(534) := '61726E696E672E742D427574746F6E2D2D6C696E6B207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20747261';
wwv_flow_imp.g_varchar2_table(535) := '6E73706172656E743B0D0A20202D2D612D627574746F6E2D626F782D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20236261396337383B0D0A7D0D0A2E742D427574746F6E2D2D7761726E696E672E';
wwv_flow_imp.g_varchar2_table(536) := '742D427574746F6E2D2D6E6F55492C0D0A2E742D427574746F6E2D2D7761726E696E672E612D427574746F6E2D2D6E6F5549207B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20236261396337383B0D0A2020636F6C6F723A202362';
wwv_flow_imp.g_varchar2_table(537) := '61396337383B0D0A7D0D0A2E742D427574746F6E2D2D73756363657373207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20233433364231443B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A2023';
wwv_flow_imp.g_varchar2_table(538) := '4646463B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20233563393332383B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D74';
wwv_flow_imp.g_varchar2_table(539) := '6578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20233336353731383B0D0A20202D2D612D627574746F6E2D6163746976652D746578742D636F6C6F723A20766172282D2D61';
wwv_flow_imp.g_varchar2_table(540) := '2D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C';
wwv_flow_imp.g_varchar2_table(541) := '6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A7D0D0A2E742D427574746F6E2D2D737563636573732E742D42757474';
wwv_flow_imp.g_varchar2_table(542) := '6F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A20233433364231443B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(543) := '612D627574746F6E2D746578742D636F6C6F723A20233562366634383B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20234646463B0D0A7D0D0A2E742D427574746F6E2D2D737563636573732E742D427574746F6E2D';
wwv_flow_imp.g_varchar2_table(544) := '2D6C696E6B207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(545) := '2D627574746F6E2D626F782D736861646F773A206E6F6E653B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233562366634383B0D0A7D0D0A2E742D427574746F6E2D2D737563636573732E742D427574746F6E2D2D6E6F55492C0D';
wwv_flow_imp.g_varchar2_table(546) := '0A2E742D427574746F6E2D2D737563636573732E612D427574746F6E2D2D6E6F5549207B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233562366634383B0D0A2020636F6C6F723A20233562366634383B0D0A7D0D0A2E75692D62';
wwv_flow_imp.g_varchar2_table(547) := '7574746F6E2D2D64616E6765722C0D0A2E742D427574746F6E2D2D64616E676572207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20234233333131463B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F';
wwv_flow_imp.g_varchar2_table(548) := '723A20234646463B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20236461343032623B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20766172282D2D612D62757474';
wwv_flow_imp.g_varchar2_table(549) := '6F6E2D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20233964326231623B0D0A20202D2D612D627574746F6E2D6163746976652D746578742D636F6C6F723A20766172';
wwv_flow_imp.g_varchar2_table(550) := '282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E64';
wwv_flow_imp.g_varchar2_table(551) := '2D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A7D0D0A2E75692D627574746F6E2D2D64616E6765722E742D';
wwv_flow_imp.g_varchar2_table(552) := '427574746F6E2D2D73696D706C652C0D0A2E742D427574746F6E2D2D64616E6765722E742D427574746F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A20234233333131463B0D0A20202D2D612D6275';
wwv_flow_imp.g_varchar2_table(553) := '74746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233939353834663B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F';
wwv_flow_imp.g_varchar2_table(554) := '723A20234646463B0D0A7D0D0A2E75692D627574746F6E2D2D64616E6765722E742D427574746F6E2D2D6C696E6B2C0D0A2E742D427574746F6E2D2D64616E6765722E742D427574746F6E2D2D6C696E6B207B0D0A20202D2D612D627574746F6E2D626F';
wwv_flow_imp.g_varchar2_table(555) := '726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D626F782D736861646F773A206E6F6E65';
wwv_flow_imp.g_varchar2_table(556) := '3B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20233939353834663B0D0A7D0D0A2E75692D627574746F6E2D2D64616E6765722E742D427574746F6E2D2D6E6F55492C0D0A2E742D427574746F6E2D2D64616E6765722E742D427574';
wwv_flow_imp.g_varchar2_table(557) := '746F6E2D2D6E6F55492C0D0A2E75692D627574746F6E2D2D64616E6765722E612D427574746F6E2D2D6E6F55492C0D0A2E742D427574746F6E2D2D64616E6765722E612D427574746F6E2D2D6E6F5549207B0D0A20202D2D612D627574746F6E2D746578';
wwv_flow_imp.g_varchar2_table(558) := '742D636F6C6F723A20233939353834663B0D0A2020636F6C6F723A20233939353834663B0D0A7D0D0A2E742D427574746F6E2D2D7072696D617279207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20233232374539';
wwv_flow_imp.g_varchar2_table(559) := '453B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20236666663B0D0A20202D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F723A20233237386662333B0D0A20202D2D612D627574746F6E2D686F7665';
wwv_flow_imp.g_varchar2_table(560) := '722D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F723A20233164366438393B0D0A20202D2D612D627574';
wwv_flow_imp.g_varchar2_table(561) := '746F6E2D6163746976652D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D6261636B67726F756E642D636F6C6F723A20766172282D';
wwv_flow_imp.g_varchar2_table(562) := '2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D627574746F6E2D666F6375732D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B';
wwv_flow_imp.g_varchar2_table(563) := '0D0A7D0D0A2E742D427574746F6E2D2D7072696D6172792E742D427574746F6E2D2D73696D706C65207B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D616C7429';
wwv_flow_imp.g_varchar2_table(564) := '3B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D616C';
wwv_flow_imp.g_varchar2_table(565) := '742D74657874293B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F6C6F723A20236666663B0D0A7D0D0A2E742D427574746F6E2D2D7072696D6172792E742D427574746F6E2D2D6C696E6B207B0D0A20202D2D612D627574746F6E';
wwv_flow_imp.g_varchar2_table(566) := '2D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D626F782D736861646F773A206E';
wwv_flow_imp.g_varchar2_table(567) := '6F6E653B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D616C742D74657874293B0D0A7D0D0A2E742D427574746F6E2D2D7072696D6172792E742D427574746F6E2D2D';
wwv_flow_imp.g_varchar2_table(568) := '6E6F55492C0D0A2E742D427574746F6E2D2D7072696D6172792E612D427574746F6E2D2D6E6F5549207B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D616C742D7465';
wwv_flow_imp.g_varchar2_table(569) := '7874293B0D0A2020636F6C6F723A20766172282D2D75742D70616C657474652D7072696D6172792D616C742D74657874293B0D0A7D0D0A2E742D466F726D2D68656C70427574746F6E207B0D0A20202D2D612D627574746F6E2D70616464696E672D793A';
wwv_flow_imp.g_varchar2_table(570) := '20766172282D2D752D73706163652D312C20302E323572656D293B0D0A20202D2D612D627574746F6E2D70616464696E672D783A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A20202D2D612D627574746F6E2D747970652D62';
wwv_flow_imp.g_varchar2_table(571) := '61636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D747970652D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D747970652D736861646F';
wwv_flow_imp.g_varchar2_table(572) := '773A206E6F6E653B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D612D627574746F6E2D686F7665722D746578742D636F';
wwv_flow_imp.g_varchar2_table(573) := '6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A7D0D0A2E742D427574746F6E2E742D427574746F6E2D2D6E6F5549202E66613A61667465722C0D0A2E742D427574746F6E2E742D4275';
wwv_flow_imp.g_varchar2_table(574) := '74746F6E2D2D6C696E6B202E66613A61667465722C0D0A2E742D427574746F6E2E742D427574746F6E2D2D73696D706C65202E66613A61667465722C0D0A2E612D427574746F6E2E612D427574746F6E2D2D6E6F5549202E66613A6166746572207B0D0A';
wwv_flow_imp.g_varchar2_table(575) := '20206261636B67726F756E642D636F6C6F723A20236666663B0D0A7D0D0A2E742D427574746F6E2D2D64616E676572202E66613A61667465722C0D0A2E742D427574746F6E2D2D73696D706C652E742D427574746F6E2D2D64616E6765723A686F766572';
wwv_flow_imp.g_varchar2_table(576) := '202E66613A6166746572207B0D0A20206261636B67726F756E642D636F6C6F723A20234233333131463B0D0A7D0D0A2E742D427574746F6E2D2D73756363657373202E66613A61667465722C0D0A2E742D427574746F6E2D2D73696D706C652E742D4275';
wwv_flow_imp.g_varchar2_table(577) := '74746F6E2D2D737563636573733A686F766572202E66613A6166746572207B0D0A20206261636B67726F756E642D636F6C6F723A20233433364231443B0D0A7D0D0A2E742D427574746F6E2D2D7072696D617279202E66613A61667465722C0D0A2E742D';
wwv_flow_imp.g_varchar2_table(578) := '427574746F6E2D2D73696D706C652E742D427574746F6E2D2D7072696D6172793A686F766572202E66613A6166746572207B0D0A20206261636B67726F756E642D636F6C6F723A20233232374539453B0D0A7D0D0A2E742D427574746F6E2D2D7761726E';
wwv_flow_imp.g_varchar2_table(579) := '696E67202E66613A61667465722C0D0A2E742D427574746F6E2D2D73696D706C652E742D427574746F6E2D2D7761726E696E673A686F766572202E66613A6166746572207B0D0A20206261636B67726F756E642D636F6C6F723A20233846353230413B0D';
wwv_flow_imp.g_varchar2_table(580) := '0A7D0D0A2E742D427574746F6E2D2D686F74202E66613A61667465722C0D0A2E742D427574746F6E2D2D73696D706C652E742D427574746F6E2D2D686F743A686F766572202E66613A6166746572207B0D0A20206261636B67726F756E642D636F6C6F72';
wwv_flow_imp.g_varchar2_table(581) := '3A20233030363838633B0D0A7D0D0A3A726F6F74207B0D0A20202D2D612D63762D6974656D2D77696474683A20313972656D3B0D0A20202D2D612D63762D666F6375732D6F75746C696E653A206E6F6E653B0D0A20202D2D612D63762D626F726465722D';
wwv_flow_imp.g_varchar2_table(582) := '77696474683A20766172282D2D752D626F726465722D772D312C20317078293B0D0A20202D2D612D63762D626F726465722D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A20202D2D612D63762D626F726465722D726164697573';
wwv_flow_imp.g_varchar2_table(583) := '3A20302E3138373572656D3B0D0A20202D2D612D63762D6261636B67726F756E642D636F6C6F723A20236666663B0D0A20202D2D612D63762D736861646F773A20302032707820347078202D327078207267626128302C20302C20302C20302E30373529';
wwv_flow_imp.g_varchar2_table(584) := '3B0D0A20202D2D612D63762D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D612D63762D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D63762D686F7665722D746578742D636F6C6F723A20766172282D2D';
wwv_flow_imp.g_varchar2_table(585) := '612D63762D746578742D636F6C6F72293B0D0A20202D2D612D63762D686F7665722D626F726465722D636F6C6F723A20766172282D2D612D63762D626F726465722D636F6C6F72293B0D0A20202D2D612D63762D686F7665722D736861646F773A203020';
wwv_flow_imp.g_varchar2_table(586) := '34707820302E3572656D2030207267626128302C20302C20302C20302E31293B0D0A20202D2D612D63762D6163746976652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D63762D6261636B67726F756E642D636F6C6F72293B0D0A20';
wwv_flow_imp.g_varchar2_table(587) := '202D2D612D63762D6163746976652D746578742D636F6C6F723A20766172282D2D612D63762D746578742D636F6C6F72293B0D0A20202D2D612D63762D6163746976652D626F726465722D636F6C6F723A20766172282D2D612D63762D626F726465722D';
wwv_flow_imp.g_varchar2_table(588) := '636F6C6F72293B0D0A20202D2D612D63762D6163746976652D736861646F773A20766172282D2D612D63762D736861646F77293B0D0A20202D2D612D63762D666F6375732D626F726465722D636F6C6F723A20233030363838633B0D0A20202D2D612D63';
wwv_flow_imp.g_varchar2_table(589) := '762D6D656469612D70616464696E672D793A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D6D656469612D70616464696E672D783A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(590) := '2D63762D6865616465722D70616464696E672D793A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D6865616465722D70616464696E672D783A20766172282D2D752D73706163652D342C203172656D293B0D0A20';
wwv_flow_imp.g_varchar2_table(591) := '202D2D612D63762D6865616465722D626F726465722D77696474683A20766172282D2D752D626F726465722D772D312C20317078293B0D0A20202D2D612D63762D6865616465722D626F726465722D636F6C6F723A207267626128302C20302C20302C20';
wwv_flow_imp.g_varchar2_table(592) := '302E3035293B0D0A20202D2D612D63762D69636F6E2D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D612D63762D69636F6E2D746578742D636F6C6F723A20236666663B0D0A20202D2D612D63762D69636F6E2D626F72';
wwv_flow_imp.g_varchar2_table(593) := '6465722D7261646975733A20313030253B0D0A20202D2D612D63762D69636F6E2D73697A653A20766172282D2D752D73697A652D31362C203172656D293B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E65722D73697A653A20766172282D2D';
wwv_flow_imp.g_varchar2_table(594) := '752D73697A652D33322C203272656D293B0D0A20202D2D612D63762D69636F6E2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D612D63762D696E697469616C732D666F6E742D7765696768743A20';
wwv_flow_imp.g_varchar2_table(595) := '3630303B0D0A20202D2D612D63762D696E697469616C732D746578742D636F6C6F723A20236666663B0D0A20202D2D612D63762D696E697469616C732D6261636B67726F756E642D636F6C6F723A20233030363838633B0D0A20202D2D612D63762D7375';
wwv_flow_imp.g_varchar2_table(596) := '627469746C652D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D78732C20302E373572656D293B0D0A20202D2D612D63762D7375627469746C652D666F6E742D7765696768743A20766172282D2D752D666F6E742D7765696768';
wwv_flow_imp.g_varchar2_table(597) := '742D6E6F726D616C2C20343030293B0D0A20202D2D612D63762D7375627469746C652D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B0D0A20202D2D612D63762D7375627469746C652D7465';
wwv_flow_imp.g_varchar2_table(598) := '78742D636F6C6F723A20233636363636363B0D0A20202D2D612D63762D626F64792D70616464696E672D783A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D626F64792D70616464696E672D793A20766172282D';
wwv_flow_imp.g_varchar2_table(599) := '2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D6D61696E636F6E74656E742D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D612D63762D6D61696E63';
wwv_flow_imp.g_varchar2_table(600) := '6F6E74656E742D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C20312E323572656D293B0D0A20202D2D612D63762D737562636F6E74656E742D666F6E742D73697A653A20302E3638373572656D3B0D0A2020';
wwv_flow_imp.g_varchar2_table(601) := '2D2D612D63762D737562636F6E74656E742D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B0D0A20202D2D612D63762D737562636F6E74656E742D746578742D636F6C6F723A202336363636';
wwv_flow_imp.g_varchar2_table(602) := '36363B0D0A20202D2D612D63762D616374696F6E732D626F726465722D77696474683A20766172282D2D752D626F726465722D772D312C20317078293B0D0A20202D2D612D63762D616374696F6E732D626F726465722D636F6C6F723A20726762612830';
wwv_flow_imp.g_varchar2_table(603) := '2C20302C20302C20302E3035293B0D0A20202D2D612D63762D616374696F6E732D70616464696E672D793A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D616374696F6E732D70616464696E672D783A20766172';
wwv_flow_imp.g_varchar2_table(604) := '282D2D752D73706163652D342C203172656D293B0D0A7D0D0A2E612D544D562D2D6361726473202E612D47562D666F6F746572207B0D0A20206D696E2D626C6F636B2D73697A653A20756E7365743B0D0A202070616464696E672D626C6F636B2D737461';
wwv_flow_imp.g_varchar2_table(605) := '72743A20303B0D0A202070616464696E672D626C6F636B2D656E643A20303B0D0A7D0D0A2E612D544D562D2D6361726473202E612D47562D666F6F746572202E6A732D72616E6765446973706C6179207B0D0A20206D617267696E2D626C6F636B2D7374';
wwv_flow_imp.g_varchar2_table(606) := '6172743A20766172282D2D612D67762D666F6F7465722D70616464696E672D79293B0D0A20206D617267696E2D626C6F636B2D656E643A20766172282D2D612D67762D666F6F7465722D70616464696E672D79293B0D0A7D0D0A2E612D43617264566965';
wwv_flow_imp.g_varchar2_table(607) := '772D66756C6C4C696E6B3A666F637573207B0D0A2020626F782D736861646F773A20696E73657420302030203020766172282D2D612D63762D626F726465722D77696474682C20766172282D2D752D626F726465722D772D302C2030292920766172282D';
wwv_flow_imp.g_varchar2_table(608) := '2D612D63762D666F6375732D626F726465722D636F6C6F72293B0D0A7D0D0A2E612D43617264566965772D6D65646961207B0D0A2020616C69676E2D6974656D733A2063656E7465723B0D0A20206A7573746966792D636F6E74656E743A2063656E7465';
wwv_flow_imp.g_varchar2_table(609) := '723B0D0A7D0D0A2E612D43617264566965772D6D656469612061207B0D0A20207472616E736974696F6E3A206F70616369747920302E327320656173653B0D0A7D0D0A2E612D43617264566965772D6D6564696120613A666F637573207B0D0A20206F70';
wwv_flow_imp.g_varchar2_table(610) := '61636974793A20302E353B0D0A7D0D0A2E612D43617264566965772D6865616465723A6C6173742D6368696C64207B0D0A20202D2D612D63762D6865616465722D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C2030';
wwv_flow_imp.g_varchar2_table(611) := '293B0D0A7D0D0A2E6861732D6D656469612D2D6669727374207B0D0A20202D2D612D63762D6D656469612D70616464696E672D793A20303B0D0A20202D2D612D63762D6D656469612D70616464696E672D783A20303B0D0A7D0D0A2E6861732D6D656469';
wwv_flow_imp.g_varchar2_table(612) := '612D2D6261636B67726F756E64207B0D0A20202D2D612D63762D6D656469612D70616464696E672D793A20766172282D2D752D73706163652D302C203072656D293B0D0A20202D2D612D63762D6D656469612D70616464696E672D783A20766172282D2D';
wwv_flow_imp.g_varchar2_table(613) := '752D73706163652D302C203072656D293B0D0A20202D2D612D63762D746578742D636F6C6F723A20236666663B0D0A20202D2D612D63762D7375627469746C652D746578742D636F6C6F723A2072676261283235352C203235352C203235352C20302E36';
wwv_flow_imp.g_varchar2_table(614) := '35293B0D0A20202D2D612D63762D737562636F6E74656E742D746578742D636F6C6F723A2072676261283235352C203235352C203235352C20302E3635293B0D0A20202D2D612D63762D62616467652D6261636B67726F756E642D636F6C6F723A207267';
wwv_flow_imp.g_varchar2_table(615) := '6261283235352C203235352C203235352C20302E3235293B0D0A7D0D0A2E6861732D6D656469612D2D6261636B67726F756E6420613A6E6F74285B636C6173735D29207B0D0A2020636F6C6F723A20696E68657269743B0D0A7D0D0A2E6861732D6D6564';
wwv_flow_imp.g_varchar2_table(616) := '69612D2D6261636B67726F756E6420613A6E6F74285B636C6173735D293A686F7665722C0D0A2E6861732D6D656469612D2D6261636B67726F756E6420613A6E6F74285B636C6173735D293A666F637573207B0D0A2020746578742D6465636F72617469';
wwv_flow_imp.g_varchar2_table(617) := '6F6E3A20756E6465726C696E653B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541207B0D0A20202D2D612D63762D6F766572666C6F773A2068696464656E3B0D0A20202D2D612D63762D6D656469612D6261636B67726F756E642D63';
wwv_flow_imp.g_varchar2_table(618) := '6F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D612D63762D6D656469612D6F7665726C61792D636F6C6F723A207267626128302C20302C20302C20302E3735293B0D0A20202D2D612D63762D6865616465722D626F72';
wwv_flow_imp.g_varchar2_table(619) := '6465722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D6865616465722D6261636B67726F756E642D636F6C6F723A20756E7365743B0D0A20202D2D612D63762D616374696F6E732D626F726465';
wwv_flow_imp.g_varchar2_table(620) := '722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D616374696F6E732D6261636B67726F756E642D636F6C6F723A20756E7365743B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E6572';
wwv_flow_imp.g_varchar2_table(621) := '2D73697A653A20766172282D2D752D73697A652D34302C20322E3572656D293B0D0A20202D2D612D63762D69636F6E2D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D293B0D0A20202D2D612D63762D69636F6E2D626F7264';
wwv_flow_imp.g_varchar2_table(622) := '65722D7261646975733A20302E3138373572656D3B0D0A20202D2D612D63762D69636F6E2D696D6167652D73697A653A20766172282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D69636F6E2D696D61';
wwv_flow_imp.g_varchar2_table(623) := '67652D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D612D63762D696E697469616C732D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D';
wwv_flow_imp.g_varchar2_table(624) := '626F726465722D726164697573293B0D0A20202D2D612D63762D696E697469616C732D73697A653A20766172282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D696E697469616C732D666F6E742D7369';
wwv_flow_imp.g_varchar2_table(625) := '7A653A20312E31323572656D3B0D0A20202D2D612D63762D696E697469616C732D666F6E742D7765696768743A203630303B0D0A20202D2D612D63762D62616467652D70616464696E673A20766172282D2D752D73706163652D312C20302E323572656D';
wwv_flow_imp.g_varchar2_table(626) := '2920766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D612D63762D62616467652D626F726465722D7261646975733A20312E323572656D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D';
wwv_flow_imp.g_varchar2_table(627) := '6D656469612D2D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D6669727374207B0D0A20202D2D612D63762D6D656469612D626F726465722D7261646975733A20302E3138373572656D3B0D0A';
wwv_flow_imp.g_varchar2_table(628) := '20202D2D612D63762D6D656469612D70616464696E672D793A20766172282D2D752D73706163652D342C203172656D293B0D0A20202D2D612D63762D6D656469612D70616464696E672D783A20766172282D2D752D73706163652D342C203172656D293B';
wwv_flow_imp.g_varchar2_table(629) := '0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D626F6479202E612D43617264566965772D6D656469612C0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D';
wwv_flow_imp.g_varchar2_table(630) := '6669727374202E612D43617264566965772D6D65646961207B0D0A20206D617267696E2D696E6C696E652D73746172743A20766172282D2D612D63762D6D656469612D70616464696E672D78293B0D0A20206D617267696E2D696E6C696E652D656E643A';
wwv_flow_imp.g_varchar2_table(631) := '20766172282D2D612D63762D6D656469612D70616464696E672D78293B0D0A202070616464696E673A20303B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D6669727374202E612D43617264566965';
wwv_flow_imp.g_varchar2_table(632) := '772D6D65646961207B0D0A20206D617267696E2D626C6F636B2D73746172743A20766172282D2D612D63762D6D656469612D70616464696E672D79293B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D69636F6E2D2D';
wwv_flow_imp.g_varchar2_table(633) := '746F70207B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E65722D73697A653A20766172282D2D752D73697A652D39362C203672656D293B0D0A20202D2D612D63762D69636F6E2D73697A653A20766172282D2D752D73697A652D34382C2033';
wwv_flow_imp.g_varchar2_table(634) := '72656D293B0D0A20202D2D612D63762D69636F6E2D626F726465722D7261646975733A20766172282D2D752D7261646975732D6D642C20302E3572656D293B0D0A20202D2D612D63762D69636F6E2D696D6167652D73697A653A20766172282D2D612D63';
wwv_flow_imp.g_varchar2_table(635) := '762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D69636F6E2D696D6167652D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D612D63';
wwv_flow_imp.g_varchar2_table(636) := '762D696E697469616C732D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D612D63762D696E697469616C732D73697A653A20766172282D2D612D63762D69636F6E2D63';
wwv_flow_imp.g_varchar2_table(637) := '6F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D696E697469616C732D666F6E742D73697A653A20322E3572656D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D6669727374202E';
wwv_flow_imp.g_varchar2_table(638) := '612D43617264566965772D686561646572202B202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E6861732D6D656469612D2D6261636B67726F756E64202E612D43617264566965772D686561';
wwv_flow_imp.g_varchar2_table(639) := '646572202B202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E612D43617264566965772D626F6479202B202E612D43617264566965772D616374696F6E73207B0D0A202070616464696E672D';
wwv_flow_imp.g_varchar2_table(640) := '626C6F636B2D73746172743A20303B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E612D43617264566965772D6974656D732D2D726F77202E742D4361726473526567696F6E2D2D7374796C6541202E612D4361726456696577';
wwv_flow_imp.g_varchar2_table(641) := '2D616374696F6E73207B0D0A2020666C65782D646972656374696F6E3A20636F6C756D6E3B0D0A2020616C69676E2D6974656D733A20666C65782D656E643B0D0A2020677269642D636F6C756D6E3A20343B0D0A2020677269642D726F772D7374617274';
wwv_flow_imp.g_varchar2_table(642) := '3A20313B0D0A2020677269642D726F772D656E643A20343B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6541202E612D43617264566965772D6974656D732D2D726F77202E612D43617264566965772D6D65646961207B0D0A20206D61';
wwv_flow_imp.g_varchar2_table(643) := '7267696E2D626C6F636B2D73746172743A20766172282D2D612D63762D6D656469612D70616464696E672D79293B0D0A20206D617267696E2D626C6F636B2D656E643A20766172282D2D612D63762D6D656469612D70616464696E672D79293B0D0A2020';
wwv_flow_imp.g_varchar2_table(644) := '6D617267696E2D696E6C696E652D656E643A20303B0D0A7D0D0A2E752D52544C202E742D4361726473526567696F6E2D2D7374796C6541202E612D43617264566965772D6974656D732D2D726F77202E612D43617264566965772D6D65646961207B0D0A';
wwv_flow_imp.g_varchar2_table(645) := '20206D617267696E2D696E6C696E652D656E643A20766172282D2D612D63762D6D656469612D70616464696E672D78293B0D0A20206D617267696E2D696E6C696E652D73746172743A20303B0D0A7D0D0A2E742D4361726473526567696F6E2D2D737479';
wwv_flow_imp.g_varchar2_table(646) := '6C6542207B0D0A20202D2D612D63762D6F766572666C6F773A2068696464656E3B0D0A20202D2D612D63762D6D656469612D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D612D63762D';
wwv_flow_imp.g_varchar2_table(647) := '6D656469612D6F7665726C61792D636F6C6F723A207267626128302C20302C20302C20302E3735293B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E65722D73697A653A20766172282D2D752D73697A652D36342C203472656D293B0D0A2020';
wwv_flow_imp.g_varchar2_table(648) := '2D2D612D63762D69636F6E2D73697A653A20766172282D2D752D73697A652D33322C203272656D293B0D0A20202D2D612D63762D69636F6E2D626F726465722D7261646975733A20766172282D2D752D7261646975732D736D2C20302E323572656D293B';
wwv_flow_imp.g_varchar2_table(649) := '0D0A20202D2D612D63762D69636F6E2D696D6167652D73697A653A20766172282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D69636F6E2D696D6167652D626F726465722D7261646975733A20766172';
wwv_flow_imp.g_varchar2_table(650) := '282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D612D63762D696E697469616C732D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D';
wwv_flow_imp.g_varchar2_table(651) := '612D63762D696E697469616C732D73697A653A20766172282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D696E697469616C732D666F6E742D73697A653A20312E373572656D3B0D0A20202D2D612D63';
wwv_flow_imp.g_varchar2_table(652) := '762D696E697469616C732D666F6E742D7765696768743A203630303B0D0A20202D2D612D63762D6D656469612D70616464696E672D793A20766172282D2D752D73706163652D302C203072656D293B0D0A20202D2D612D63762D6D656469612D70616464';
wwv_flow_imp.g_varchar2_table(653) := '696E672D783A20766172282D2D752D73706163652D302C203072656D293B0D0A20202D2D612D63762D6865616465722D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D68656164';
wwv_flow_imp.g_varchar2_table(654) := '65722D6261636B67726F756E642D636F6C6F723A20756E7365743B0D0A20202D2D612D63762D616374696F6E732D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D616374696F6E';
wwv_flow_imp.g_varchar2_table(655) := '732D6261636B67726F756E642D636F6C6F723A20756E7365743B0D0A20202D2D612D63762D7469746C652D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D786C2C20312E323572656D293B0D0A20202D2D612D63762D7469746C';
wwv_flow_imp.g_varchar2_table(656) := '652D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D6C672C20312E373572656D293B0D0A20202D2D612D63762D62616467652D70616464696E673A20766172282D2D752D73706163652D312C20302E323572656D2920';
wwv_flow_imp.g_varchar2_table(657) := '766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D63762D62616467652D626F726465722D7261646975733A20312E323572656D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69';
wwv_flow_imp.g_varchar2_table(658) := '636F6E2D2D746F70207B0D0A20202D2D612D63762D69636F6E2D636F6E7461696E65722D73697A653A20766172282D2D752D73697A652D3131322C203772656D293B0D0A20202D2D612D63762D69636F6E2D73697A653A20766172282D2D752D73697A65';
wwv_flow_imp.g_varchar2_table(659) := '2D33322C203272656D293B0D0A20202D2D612D63762D69636F6E2D626F726465722D7261646975733A20766172282D2D752D7261646975732D736D2C20302E323572656D293B0D0A20202D2D612D63762D69636F6E2D696D6167652D73697A653A207661';
wwv_flow_imp.g_varchar2_table(660) := '72282D2D612D63762D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D69636F6E2D696D6167652D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A';
wwv_flow_imp.g_varchar2_table(661) := '20202D2D612D63762D696E697469616C732D626F726465722D7261646975733A20766172282D2D612D63762D69636F6E2D626F726465722D726164697573293B0D0A20202D2D612D63762D696E697469616C732D73697A653A20766172282D2D612D6376';
wwv_flow_imp.g_varchar2_table(662) := '2D69636F6E2D636F6E7461696E65722D73697A65293B0D0A20202D2D612D63762D696E697469616C732D666F6E742D73697A653A203372656D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D746F70';
wwv_flow_imp.g_varchar2_table(663) := '202E612D43617264566965772D69636F6E57726170207B0D0A20206D617267696E2D696E6C696E652D73746172743A2063616C6328766172282D2D612D63762D6865616465722D70616464696E672D7829202A202D31293B0D0A20206D617267696E2D69';
wwv_flow_imp.g_varchar2_table(664) := '6E6C696E652D656E643A2063616C6328766172282D2D612D63762D6865616465722D70616464696E672D7829202A202D31293B0D0A20206D617267696E2D626C6F636B2D73746172743A2063616C6328766172282D2D612D63762D6865616465722D7061';
wwv_flow_imp.g_varchar2_table(665) := '6464696E672D7929202A202D31293B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D746F70202E612D43617264566965772D69636F6E57726170202E612D43617264566965772D696E697469616C732C';
wwv_flow_imp.g_varchar2_table(666) := '0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D746F70202E612D43617264566965772D69636F6E57726170202E612D43617264566965772D69636F6E2C0D0A2E742D4361726473526567696F6E2D2D7374796C';
wwv_flow_imp.g_varchar2_table(667) := '6542202E6861732D69636F6E2D2D746F70202E612D43617264566965772D69636F6E57726170202E612D43617264566965772D69636F6E496D67207B0D0A2020696E6C696E652D73697A653A20313030253B0D0A2020626F726465722D7261646975733A';
wwv_flow_imp.g_varchar2_table(668) := '20303B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D746F70202E612D43617264566965772D69636F6E3A6265666F7265207B0D0A2020626F726465722D7261646975733A20313030253B0D0A202062';
wwv_flow_imp.g_varchar2_table(669) := '61636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E31293B0D0A2020746578742D736861646F773A20302031707820317078207267626128302C20302C20302C20302E31293B0D0A20206D617267696E3A206175746F3B0D';
wwv_flow_imp.g_varchar2_table(670) := '0A202070616464696E673A2063616C6328766172282D2D612D63762D69636F6E2D73697A6529202F2032293B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D7374617274202E612D4361726456696577';
wwv_flow_imp.g_varchar2_table(671) := '2D69636F6E57726170207B0D0A20206D617267696E2D626C6F636B2D656E643A20766172282D2D612D63762D6865616465722D6974656D2D73706163696E672D782C20766172282D2D752D73706163652D332C20302E373572656D29293B0D0A7D0D0A2E';
wwv_flow_imp.g_varchar2_table(672) := '742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E2D2D656E64202E612D43617264566965772D69636F6E57726170207B0D0A20206D617267696E2D626C6F636B2D73746172743A20766172282D2D612D63762D686561646572';
wwv_flow_imp.g_varchar2_table(673) := '2D6974656D2D73706163696E672D782C20766172282D2D752D73706163652D332C20302E373572656D29293B0D0A2020677269642D617265613A2062616467652D626F74746F6D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C654220';
wwv_flow_imp.g_varchar2_table(674) := '2E6861732D69636F6E2D2D656E64202E612D43617264566965772D686561646572426F6479207B0D0A2020677269642D617265613A2069636F6E2D746F703B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E6861732D69636F6E';
wwv_flow_imp.g_varchar2_table(675) := '2D2D656E64202E612D43617264566965772D6261646765207B0D0A2020677269642D617265613A20626F64793B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D69636F6E57726170207B0D0A202067';
wwv_flow_imp.g_varchar2_table(676) := '7269642D617265613A2069636F6E2D746F703B0D0A20206D617267696E2D696E6C696E652D656E643A20756E7365743B0D0A20206D617267696E2D696E6C696E652D73746172743A20756E7365743B0D0A2020646973706C61793A20666C65783B0D0A20';
wwv_flow_imp.g_varchar2_table(677) := '206A7573746966792D636F6E74656E743A2063656E7465723B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D686561646572426F6479207B0D0A2020746578742D616C69676E3A2063656E7465723B';
wwv_flow_imp.g_varchar2_table(678) := '0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D6261646765207B0D0A20206D617267696E2D696E6C696E652D73746172743A206175746F3B0D0A20206D617267696E2D696E6C696E652D656E643A20';
wwv_flow_imp.g_varchar2_table(679) := '6175746F3B0D0A2020677269642D617265613A2062616467652D626F74746F6D3B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D62616467653A6E6F74283A66697273742D6368696C6429207B0D0A';
wwv_flow_imp.g_varchar2_table(680) := '20206D617267696E2D626C6F636B2D73746172743A20766172282D2D612D63762D6865616465722D6974656D2D73706163696E672D782C20766172282D2D752D73706163652D332C20302E373572656D29293B0D0A7D0D0A2E742D436172647352656769';
wwv_flow_imp.g_varchar2_table(681) := '6F6E2D2D7374796C6542202E612D43617264566965772D62616467654C6162656C207B0D0A2020626F726465723A20756E7365743B0D0A2020636C69703A20756E7365743B0D0A2020636C69702D706174683A20756E7365743B0D0A2020626C6F636B2D';
wwv_flow_imp.g_varchar2_table(682) := '73697A653A20756E7365743B0D0A20206D617267696E3A20756E7365743B0D0A20206F766572666C6F773A20756E7365743B0D0A202070616464696E673A20756E7365743B0D0A2020706F736974696F6E3A20756E7365743B0D0A2020696E6C696E652D';
wwv_flow_imp.g_varchar2_table(683) := '73697A653A20756E7365743B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D616374696F6E73207B0D0A2020666C65782D646972656374696F6E3A20636F6C756D6E3B0D0A7D0D0A2E742D43617264';
wwv_flow_imp.g_varchar2_table(684) := '73526567696F6E2D2D7374796C6542202E612D43617264566965772D616374696F6E735072696D617279202E612D43617264566965772D627574746F6E207B0D0A2020696E6C696E652D73697A653A20313030253B0D0A7D0D0A2E742D43617264735265';
wwv_flow_imp.g_varchar2_table(685) := '67696F6E2D2D7374796C6542202E612D43617264566965772D616374696F6E735072696D617279202E612D43617264566965772D627574746F6E202B202E612D43617264566965772D627574746F6E207B0D0A20206D617267696E2D626C6F636B2D7374';
wwv_flow_imp.g_varchar2_table(686) := '6172743A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D616374696F6E735365636F6E64617279207B0D0A2020746578742D616C';
wwv_flow_imp.g_varchar2_table(687) := '69676E3A2063656E7465723B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6542202E612D43617264566965772D616374696F6E735365636F6E646172793A6E6F74283A6F6E6C792D6368696C6429207B0D0A20206D617267696E2D626C';
wwv_flow_imp.g_varchar2_table(688) := '6F636B2D73746172743A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543207B0D0A20202D2D612D63762D6F766572666C6F773A2068696464656E3B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(689) := '2D63762D6D656469612D6261636B67726F756E642D636F6C6F723A207267626128302C20302C20302C20302E303235293B0D0A20202D2D612D63762D6D656469612D6F7665726C61792D636F6C6F723A207267626128302C20302C20302C20302E373529';
wwv_flow_imp.g_varchar2_table(690) := '3B0D0A20202D2D612D63762D6D656469612D70616464696E672D793A20766172282D2D752D73706163652D302C203072656D293B0D0A20202D2D612D63762D6D656469612D70616464696E672D783A20766172282D2D752D73706163652D302C20307265';
wwv_flow_imp.g_varchar2_table(691) := '6D293B0D0A20202D2D612D63762D6865616465722D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D6865616465722D6261636B67726F756E642D636F6C6F723A20756E7365743B';
wwv_flow_imp.g_varchar2_table(692) := '0D0A20202D2D612D63762D616374696F6E732D626F726465722D77696474683A20766172282D2D752D626F726465722D772D302C2030293B0D0A20202D2D612D63762D616374696F6E732D6261636B67726F756E642D636F6C6F723A20756E7365743B0D';
wwv_flow_imp.g_varchar2_table(693) := '0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D7469746C652E6861732D626F64793A6E6F74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D436172647352656769';
wwv_flow_imp.g_varchar2_table(694) := '6F6E2D2D7374796C6543202E6861732D7469746C652E6861732D7365636F6E646172793A6E6F74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C654320';
wwv_flow_imp.g_varchar2_table(695) := '2E6861732D7375627469746C652E6861732D626F64793A6E6F74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D7375627469746C65';
wwv_flow_imp.g_varchar2_table(696) := '2E6861732D7365636F6E646172793A6E6F74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D69636F6E2E6861732D626F64793A6E6F';
wwv_flow_imp.g_varchar2_table(697) := '74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D69636F6E2E6861732D7365636F6E646172793A6E6F74282E6861732D6D65646961';
wwv_flow_imp.g_varchar2_table(698) := '2D2D626F647929202E612D43617264566965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D62616467652E6861732D626F64793A6E6F74282E6861732D6D656469612D2D626F647929202E612D4361726456';
wwv_flow_imp.g_varchar2_table(699) := '6965772D626F64792C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E6861732D62616467652E6861732D7365636F6E646172793A6E6F74282E6861732D6D656469612D2D626F647929202E612D43617264566965772D626F6479207B0D';
wwv_flow_imp.g_varchar2_table(700) := '0A202070616464696E672D626C6F636B2D73746172743A20303B0D0A7D0D0A406D6564696120286D61782D77696474683A20373637707829207B0D0A20202E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D697465';
wwv_flow_imp.g_varchar2_table(701) := '6D732D2D726F77202E612D4361726456696577207B0D0A20202020646973706C61793A20666C65783B0D0A20207D0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E6861';
wwv_flow_imp.g_varchar2_table(702) := '732D69636F6E2D2D7374617274202E612D43617264566965772D626F6479207B0D0A2020677269642D636F6C756D6E2D73746172743A20323B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D697465';
wwv_flow_imp.g_varchar2_table(703) := '6D732D2D726F77202E6861732D6D656469612D2D6669727374202E612D43617264566965772D626F6479207B0D0A2020677269642D636F6C756D6E2D73746172743A20323B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D';
wwv_flow_imp.g_varchar2_table(704) := '43617264566965772D6974656D732D2D726F77202E6861732D6D656469612D2D66697273742E6861732D69636F6E2D2D7374617274202E612D43617264566965772D626F6479207B0D0A2020677269642D636F6C756D6E2D73746172743A20333B0D0A7D';
wwv_flow_imp.g_varchar2_table(705) := '0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E612D43617264566965772D616374696F6E73207B0D0A2020666C65782D646972656374696F6E3A20636F6C756D6E3B0D0A2020';
wwv_flow_imp.g_varchar2_table(706) := '616C69676E2D6974656D733A2063656E7465723B0D0A2020677269642D636F6C756D6E3A20343B0D0A2020677269642D726F772D73746172743A20313B0D0A2020677269642D726F772D656E643A20323B0D0A2020616C69676E2D73656C663A2063656E';
wwv_flow_imp.g_varchar2_table(707) := '7465723B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E6861732D626F6479202E612D43617264566965772D616374696F6E73207B0D0A2020616C69676E2D6974656D';
wwv_flow_imp.g_varchar2_table(708) := '733A20666C65782D656E643B0D0A2020677269642D726F772D656E643A20343B0D0A7D0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E612D43617264566965773A6E6F74282E';
wwv_flow_imp.g_varchar2_table(709) := '6861732D69636F6E292C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E6861732D69636F6E2D2D746F702C0D0A2E742D4361726473526567696F6E2D2D7374796C6543202E61';
wwv_flow_imp.g_varchar2_table(710) := '2D43617264566965772D6974656D732D2D726F77202E6861732D69636F6E2D2D656E64207B0D0A20202D2D612D63762D69636F6E2D7370616365723A20766172282D2D752D73706163652D302C203072656D293B0D0A7D0D0A406D6564696120286D6178';
wwv_flow_imp.g_varchar2_table(711) := '2D77696474683A20373637707829207B0D0A20202E742D4361726473526567696F6E2D2D7374796C6543202E612D43617264566965772D6974656D732D2D726F77202E6861732D6D65646961207B0D0A20202020677269642D74656D706C6174652D636F';
wwv_flow_imp.g_varchar2_table(712) := '6C756D6E733A206D696E6D617828766172282D2D752D73697A652D32302C20312E323572656D292C20766172282D2D752D73697A652D38302C203572656D2929206D696E6D617828302C20766172282D2D612D63762D69636F6E2D7370616365722C2076';
wwv_flow_imp.g_varchar2_table(713) := '6172282D2D752D73706163652D31312C20322E373572656D29292920316672206D696E6D617828302C206175746F293B0D0A20207D0D0A7D0D0A612D636F6D626F626F78207B0D0A20202D2D612D636869702D72656D6F76652D70616464696E673A2076';
wwv_flow_imp.g_varchar2_table(714) := '6172282D2D752D73697A652D312C20302E3036323572656D293B0D0A7D0D0A2E742D466F726D2D2D6C617267652C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765207B0D0A20202D2D75742D6669656C642D6C6162656C2D';
wwv_flow_imp.g_varchar2_table(715) := '666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D75742D6669656C642D6C6162656C2D70616464696E672D793A20766172282D2D752D73706163652D322C20302E3572656D293B';
wwv_flow_imp.g_varchar2_table(716) := '0D0A20202D2D612D6669656C642D696E7075742D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20766172282D2D';
wwv_flow_imp.g_varchar2_table(717) := '752D73706163652D322C20302E3572656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D75742D6669656C642D696E7075742D69636F6E';
wwv_flow_imp.g_varchar2_table(718) := '2D70616464696E672D783A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D75742D6669656C642D696E7075742D69636F6E2D70616464696E672D793A20766172282D2D752D73706163652D322C20302E3572656D293B0D';
wwv_flow_imp.g_varchar2_table(719) := '0A20202D2D612D636865636B626F782D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D293B0D0A20202D2D612D636865636B626F782D69636F6E2D73697A653A20312E31323572656D3B0D0A20202D2D612D636865636B626F';
wwv_flow_imp.g_varchar2_table(720) := '782D6C6162656C2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D612D636865636B626F782D6C6162656C2D6C696E652D6865696768743A20766172282D2D752D6C696E652D';
wwv_flow_imp.g_varchar2_table(721) := '6865696768742D736D2C20312E323572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D70616464696E672D793A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D70616464';
wwv_flow_imp.g_varchar2_table(722) := '696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D78732C20302E373572656D293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(723) := '2D75742D70696C6C627574746F6E2D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B0D0A20202D2D75742D70696C6C627574746F6E2D636865636B626F782D6F66667365743A20766172282D';
wwv_flow_imp.g_varchar2_table(724) := '2D752D73706163652D315F352C20302E33373572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D636865636B626F782D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B0D0A2020';
wwv_flow_imp.g_varchar2_table(725) := '2D2D612D706F7075706C6F762D636869702D6D617267696E2D783A20766172282D2D752D73706163652D305F352C20302E31323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D6D617267696E2D793A20766172282D2D752D737061';
wwv_flow_imp.g_varchar2_table(726) := '63652D305F352C20302E31323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D612D706F7075706C6F762D';
wwv_flow_imp.g_varchar2_table(727) := '636869702D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C20312E323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D70616464696E672D793A20766172282D2D752D73706163652D305F';
wwv_flow_imp.g_varchar2_table(728) := '352C20302E31323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D70616464696E672D783A20766172282D2D752D73706163652D315F352C20302E33373572656D293B0D0A20202D2D612D7377697463682D77696474683A20766172';
wwv_flow_imp.g_varchar2_table(729) := '282D2D752D73697A652D36302C20332E373572656D293B0D0A20202D2D612D7377697463682D70616464696E672D793A20302E3138373572656D3B0D0A20202D2D612D7377697463682D70616464696E672D783A20302E3138373572656D3B0D0A20202D';
wwv_flow_imp.g_varchar2_table(730) := '2D612D7377697463682D746F67676C652D77696474683A20766172282D2D752D73697A652D32362C20312E36323572656D293B0D0A20202D2D612D7377697463682D746F67676C652D6865696768743A20766172282D2D752D73697A652D32362C20312E';
wwv_flow_imp.g_varchar2_table(731) := '36323572656D293B0D0A7D0D0A2E742D466F726D2D2D6C61726765202E742D466F726D2D6974656D546578742C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E742D466F726D2D6974656D54657874207B0D0A20206C';
wwv_flow_imp.g_varchar2_table(732) := '696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D32786C2C203272656D293B0D0A2020666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E38373572656D293B0D0A7D0D0A2E742D466F';
wwv_flow_imp.g_varchar2_table(733) := '726D2D2D6C61726765202E617065782D6974656D2D69636F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E617065782D6974656D2D69636F6E2C0D0A2E742D466F726D2D2D6C617267652E617065782D6974656D';
wwv_flow_imp.g_varchar2_table(734) := '2D777261707065722D2D636F6C6F722D7069636B65722C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B6572207B0D0A20202D2D612D69636F6E';
wwv_flow_imp.g_varchar2_table(735) := '2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A7D0D0A2E742D466F726D2D2D6C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B65722C0D0A2E742D466F726D2D666965';
wwv_flow_imp.g_varchar2_table(736) := '6C64436F6E7461696E65722D2D6C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B6572207B0D0A20202D2D612D69636F6E2D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D293B0D0A20';
wwv_flow_imp.g_varchar2_table(737) := '202D2D612D6974656D2D69636F6E2D6F66667365743A2063616C6328766172282D2D612D69636F6E2D73697A652C20766172282D2D752D73697A652D31362C203172656D2929202B20766172282D2D612D69636F6E2D70616464696E6729293B0D0A7D0D';
wwv_flow_imp.g_varchar2_table(738) := '0A2E742D466F726D2D2D6C61726765202E617065782D6974656D2D67726F75702D2D636F6C6F722D7069636B6572202E612D427574746F6E2D2D636F6C6F725069636B65724F6E6C792C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D';
wwv_flow_imp.g_varchar2_table(739) := '6C61726765202E617065782D6974656D2D67726F75702D2D636F6C6F722D7069636B6572202E612D427574746F6E2D2D636F6C6F725069636B65724F6E6C79207B0D0A20202D2D612D636F6C6F722D7069636B65722D636F6C6F722D6F6E6C792D686569';
wwv_flow_imp.g_varchar2_table(740) := '6768743A20766172282D2D752D73697A652D31362C203172656D293B0D0A20202D2D612D636F6C6F722D7069636B65722D636F6C6F722D6F6E6C792D77696474683A20766172282D2D752D73697A652D33322C203272656D293B0D0A20202D2D612D6275';
wwv_flow_imp.g_varchar2_table(741) := '74746F6E2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A7D0D0A2E742D466F726D2D2D6C617267652E617065782D6974656D2D777261707065722D2D6861732D69636F6E2C0D0A2E742D466F726D2D666965';
wwv_flow_imp.g_varchar2_table(742) := '6C64436F6E7461696E65722D2D6C617267652E617065782D6974656D2D777261707065722D2D6861732D69636F6E207B0D0A20202D2D612D69636F6E2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D';
wwv_flow_imp.g_varchar2_table(743) := '2D612D6974656D2D69636F6E2D6F66667365743A2063616C6328766172282D2D612D69636F6E2D73697A652C20766172282D2D752D73697A652D31362C203172656D2929202B20766172282D2D612D69636F6E2D70616464696E6729293B0D0A7D0D0A2E';
wwv_flow_imp.g_varchar2_table(744) := '742D466F726D2D2D6C61726765202E742D466F726D2D6974656D57726170706572202E612D427574746F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E742D466F726D2D6974656D57726170706572202E612D42';
wwv_flow_imp.g_varchar2_table(745) := '7574746F6E2C0D0A2E742D466F726D2D2D6C61726765202E742D466F726D2D6974656D57726170706572202E742D466F726D2D68656C70427574746F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E742D466F72';
wwv_flow_imp.g_varchar2_table(746) := '6D2D6974656D57726170706572202E742D466F726D2D68656C70427574746F6E2C0D0A2E742D466F726D2D2D6C61726765202E617065782D6974656D2D66696C652D2D6E61746976653A3A2D7765626B69742D66696C652D75706C6F61642D627574746F';
wwv_flow_imp.g_varchar2_table(747) := '6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E617065782D6974656D2D66696C652D2D6E61746976653A3A2D7765626B69742D66696C652D75706C6F61642D627574746F6E207B0D0A20202D2D612D627574746F';
wwv_flow_imp.g_varchar2_table(748) := '6E2D70616464696E672D793A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D612D627574746F6E2D70616464696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D6963';
wwv_flow_imp.g_varchar2_table(749) := '6F6E2D73697A653A20766172282D2D752D73697A652D31362C203172656D293B0D0A7D0D0A2E742D466F726D2D2D6C61726765202E617065782D6974656D2D67726F75702D2D73687574746C652073656C6563742E73687574746C655F6C6566742C0D0A';
wwv_flow_imp.g_varchar2_table(750) := '2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E617065782D6974656D2D67726F75702D2D73687574746C652073656C6563742E73687574746C655F6C6566742C0D0A2E742D466F726D2D2D6C61726765202E617065782D69';
wwv_flow_imp.g_varchar2_table(751) := '74656D2D67726F75702D2D73687574746C652073656C6563742E73687574746C655F72696768742C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C61726765202E617065782D6974656D2D67726F75702D2D73687574746C65207365';
wwv_flow_imp.g_varchar2_table(752) := '6C6563742E73687574746C655F7269676874207B0D0A20206D696E2D626C6F636B2D73697A653A20766172282D2D752D73697A652D3138302C2031312E323572656D293B0D0A7D0D0A2E742D466F726D2D2D786C617267652C0D0A2E742D466F726D2D66';
wwv_flow_imp.g_varchar2_table(753) := '69656C64436F6E7461696E65722D2D786C61726765207B0D0A20202D2D75742D6669656C642D6C6162656C2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A20202D2D75742D6669656C642D6C61';
wwv_flow_imp.g_varchar2_table(754) := '62656C2D70616464696E672D793A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D6669656C642D696E7075742D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B';
wwv_flow_imp.g_varchar2_table(755) := '0D0A20202D2D612D6669656C642D696E7075742D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C20312E323572656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20766172';
wwv_flow_imp.g_varchar2_table(756) := '282D2D752D73706163652D325F352C20302E36323572656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20766172282D2D752D73706163652D325F352C20302E36323572656D293B0D0A20202D2D75742D6669656C64';
wwv_flow_imp.g_varchar2_table(757) := '2D696E7075742D69636F6E2D70616464696E672D783A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D75742D6669656C642D696E7075742D69636F6E2D70616464696E672D793A20766172282D2D752D73706163652D33';
wwv_flow_imp.g_varchar2_table(758) := '2C20302E373572656D293B0D0A20202D2D612D636865636B626F782D73697A653A20766172282D2D752D73697A652D32342C20312E3572656D293B0D0A20202D2D612D636865636B626F782D69636F6E2D73697A653A20312E31323572656D3B0D0A2020';
wwv_flow_imp.g_varchar2_table(759) := '2D2D612D636865636B626F782D6C6162656C2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A20202D2D612D636865636B626F782D6C6162656C2D6C696E652D6865696768743A20766172282D2D';
wwv_flow_imp.g_varchar2_table(760) := '752D6C696E652D6865696768742D6D642C20312E3572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D70616464696E672D793A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D75742D70696C6C62757474';
wwv_flow_imp.g_varchar2_table(761) := '6F6E2D70616464696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D736D2C20302E3837357265';
wwv_flow_imp.g_varchar2_table(762) := '6D293B0D0A20202D2D75742D70696C6C627574746F6E2D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B0D0A20202D2D75742D70696C6C627574746F6E2D636865636B626F782D6F66667365';
wwv_flow_imp.g_varchar2_table(763) := '743A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D75742D70696C6C627574746F6E2D636865636B626F782D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D78732C203172656D293B';
wwv_flow_imp.g_varchar2_table(764) := '0D0A20202D2D612D706F7075706C6F762D636869702D6D617267696E2D783A20766172282D2D752D73706163652D305F352C20302E31323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D6D617267696E2D793A20766172282D2D75';
wwv_flow_imp.g_varchar2_table(765) := '2D73706163652D305F352C20302E31323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A20202D2D612D706F7075706C6F762D';
wwv_flow_imp.g_varchar2_table(766) := '636869702D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D6D642C20312E3572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D70616464696E672D793A20766172282D2D752D73706163652D312C20';
wwv_flow_imp.g_varchar2_table(767) := '302E323572656D293B0D0A20202D2D612D706F7075706C6F762D636869702D70616464696E672D783A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D612D7377697463682D77696474683A20342E373572656D3B0D0A20';
wwv_flow_imp.g_varchar2_table(768) := '202D2D612D7377697463682D70616464696E672D793A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A20202D2D612D7377697463682D70616464696E672D783A20766172282D2D752D73706163652D312C20302E323572656D29';
wwv_flow_imp.g_varchar2_table(769) := '3B0D0A20202D2D612D7377697463682D746F67676C652D77696474683A20766172282D2D752D73697A652D33322C203272656D293B0D0A20202D2D612D7377697463682D746F67676C652D6865696768743A20766172282D2D752D73697A652D33322C20';
wwv_flow_imp.g_varchar2_table(770) := '3272656D293B0D0A7D0D0A2E742D466F726D2D2D786C61726765202E742D466F726D2D6974656D546578742C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C61726765202E742D466F726D2D6974656D54657874207B0D0A20206C';
wwv_flow_imp.g_varchar2_table(771) := '696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D34786C2C20322E3572656D293B0D0A2020666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A7D0D0A2E742D466F726D';
wwv_flow_imp.g_varchar2_table(772) := '2D2D786C61726765202E617065782D6974656D2D69636F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C61726765202E617065782D6974656D2D69636F6E2C0D0A2E742D466F726D2D2D786C617267652E617065782D697465';
wwv_flow_imp.g_varchar2_table(773) := '6D2D777261707065722D2D636F6C6F722D7069636B65722C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B6572207B0D0A20202D2D612D6963';
wwv_flow_imp.g_varchar2_table(774) := '6F6E2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A7D0D0A2E742D466F726D2D2D786C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B65722C0D0A2E742D466F726D2D';
wwv_flow_imp.g_varchar2_table(775) := '6669656C64436F6E7461696E65722D2D786C617267652E617065782D6974656D2D777261707065722D2D636F6C6F722D7069636B6572207B0D0A20202D2D612D69636F6E2D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D29';
wwv_flow_imp.g_varchar2_table(776) := '3B0D0A20202D2D612D6974656D2D69636F6E2D6F66667365743A2063616C6328766172282D2D612D69636F6E2D73697A652C20766172282D2D752D73697A652D31362C203172656D2929202B20766172282D2D612D69636F6E2D70616464696E6729293B';
wwv_flow_imp.g_varchar2_table(777) := '0D0A7D0D0A2E742D466F726D2D2D786C61726765202E617065782D6974656D2D67726F75702D2D636F6C6F722D7069636B6572202E612D427574746F6E2D2D636F6C6F725069636B65724F6E6C792C0D0A2E742D466F726D2D6669656C64436F6E746169';
wwv_flow_imp.g_varchar2_table(778) := '6E65722D2D786C61726765202E617065782D6974656D2D67726F75702D2D636F6C6F722D7069636B6572202E612D427574746F6E2D2D636F6C6F725069636B65724F6E6C79207B0D0A20202D2D612D636F6C6F722D7069636B65722D636F6C6F722D6F6E';
wwv_flow_imp.g_varchar2_table(779) := '6C792D6865696768743A20766172282D2D752D73697A652D32342C20312E3572656D293B0D0A20202D2D612D636F6C6F722D7069636B65722D636F6C6F722D6F6E6C792D77696474683A20766172282D2D752D73697A652D33322C203272656D293B0D0A';
wwv_flow_imp.g_varchar2_table(780) := '20202D2D612D627574746F6E2D70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A7D0D0A2E742D466F726D2D2D786C61726765202E742D466F726D2D6974656D57726170706572202E612D427574746F6E2C0D0A';
wwv_flow_imp.g_varchar2_table(781) := '2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C61726765202E742D466F726D2D6974656D57726170706572202E612D427574746F6E2C0D0A2E742D466F726D2D2D786C61726765202E742D466F726D2D6974656D57726170706572202E';
wwv_flow_imp.g_varchar2_table(782) := '742D466F726D2D68656C70427574746F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C61726765202E742D466F726D2D6974656D57726170706572202E742D466F726D2D68656C70427574746F6E2C0D0A2E742D466F726D2D';
wwv_flow_imp.g_varchar2_table(783) := '2D786C61726765202E617065782D6974656D2D66696C652D2D6E61746976653A3A2D7765626B69742D66696C652D75706C6F61642D627574746F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C61726765202E617065782D69';
wwv_flow_imp.g_varchar2_table(784) := '74656D2D66696C652D2D6E61746976653A3A2D7765626B69742D66696C652D75706C6F61642D627574746F6E207B0D0A20202D2D612D627574746F6E2D70616464696E672D793A20302E3638373572656D3B0D0A20202D2D612D627574746F6E2D706164';
wwv_flow_imp.g_varchar2_table(785) := '64696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D69636F6E2D73697A653A20766172282D2D752D73697A652D31362C203172656D293B0D0A7D0D0A2E742D466F726D2D2D786C617267652E617065';
wwv_flow_imp.g_varchar2_table(786) := '782D6974656D2D777261707065722D2D6861732D69636F6E2C0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C617267652E617065782D6974656D2D777261707065722D2D6861732D69636F6E207B0D0A20202D2D612D69636F6E2D';
wwv_flow_imp.g_varchar2_table(787) := '70616464696E673A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D612D6974656D2D69636F6E2D6F66667365743A2063616C6328766172282D2D612D69636F6E2D73697A652C20766172282D2D752D73697A652D31362C';
wwv_flow_imp.g_varchar2_table(788) := '203172656D2929202B20766172282D2D612D69636F6E2D70616464696E6729293B0D0A7D0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D666C6F6174696E674C6162656C2E742D466F726D2D6669656C64436F6E7461696E65722D2D6C';
wwv_flow_imp.g_varchar2_table(789) := '617267652C0D0A2E742D466F726D2D2D6C61726765202E742D466F726D2D6669656C64436F6E7461696E65722D2D666C6F6174696E674C6162656C207B0D0A20202D2D75742D6669656C642D6C6162656C2D666F6E742D73697A653A20766172282D2D75';
wwv_flow_imp.g_varchar2_table(790) := '2D666F6E742D73697A652D6D642C203172656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D6669656C642D696E7075742D7061';
wwv_flow_imp.g_varchar2_table(791) := '6464696E672D793A20766172282D2D752D73706163652D325F352C20302E36323572656D293B0D0A20202D2D612D6669656C642D696E7075742D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A20';
wwv_flow_imp.g_varchar2_table(792) := '202D2D612D6669656C642D696E7075742D6C696E652D6865696768743A20312E31323572656D3B0D0A20202D2D612D636869702D696E7075742D6C696E652D6865696768743A20312E31323572656D3B0D0A20202D2D75742D6669656C642D666C2D6C61';
wwv_flow_imp.g_varchar2_table(793) := '62656C2D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C20312E323572656D293B0D0A20202D2D75742D6669656C642D666C2D6C6162656C2D666F6E742D73697A653A20766172282D2D752D666F6E742D7369';
wwv_flow_imp.g_varchar2_table(794) := '7A652D78732C20302E373572656D293B0D0A7D0D0A2E742D466F726D2D6669656C64436F6E7461696E65722D2D666C6F6174696E674C6162656C2E742D466F726D2D6669656C64436F6E7461696E65722D2D786C617267652C0D0A2E742D466F726D2D2D';
wwv_flow_imp.g_varchar2_table(795) := '786C61726765202E742D466F726D2D6669656C64436F6E7461696E65722D2D666C6F6174696E674C6162656C207B0D0A20202D2D75742D6669656C642D6C6162656C2D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C20';
wwv_flow_imp.g_varchar2_table(796) := '3172656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D783A20766172282D2D752D73706163652D332C20302E373572656D293B0D0A20202D2D612D6669656C642D696E7075742D70616464696E672D793A20766172282D2D';
wwv_flow_imp.g_varchar2_table(797) := '752D73706163652D332C20302E373572656D293B0D0A20202D2D612D6669656C642D696E7075742D666F6E742D73697A653A20766172282D2D752D666F6E742D73697A652D6D642C203172656D293B0D0A20202D2D612D6669656C642D696E7075742D6C';
wwv_flow_imp.g_varchar2_table(798) := '696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C20312E323572656D293B0D0A20202D2D612D636869702D696E7075742D6C696E652D6865696768743A20766172282D2D752D6C696E652D6865696768742D736D2C';
wwv_flow_imp.g_varchar2_table(799) := '20312E323572656D293B0D0A20202D2D75742D6669656C642D666C2D6C6162656C2D6C696E652D6865696768743A20312E33373572656D3B0D0A20202D2D75742D6669656C642D666C2D6C6162656C2D666F6E742D73697A653A20766172282D2D752D66';
wwv_flow_imp.g_varchar2_table(800) := '6F6E742D73697A652D736D2C20302E38373572656D293B0D0A20202D2D75742D6669656C642D696E7075742D69636F6E2D70616464696E672D783A20766172282D2D752D73706163652D325F352C20302E36323572656D293B0D0A7D0D0A2E726F2D6368';
wwv_flow_imp.g_varchar2_table(801) := '65636B626F782C0D0A2E752D636865636B626F783A6265666F72652C0D0A2E752D726164696F3A6265666F7265207B0D0A20207472616E73666F726D2D6F726967696E3A2063656E7465722063656E7465723B0D0A20207472616E736974696F6E3A2074';
wwv_flow_imp.g_varchar2_table(802) := '72616E73666F726D20302E3132357320656173652C206261636B67726F756E642D636F6C6F7220302E31357320656173652C20626F782D736861646F7720302E31357320656173652C20626F726465722D636F6C6F7220302E31357320656173653B0D0A';
wwv_flow_imp.g_varchar2_table(803) := '7D0D0A2E726F2D636865636B626F783A6265666F72652C0D0A2E752D636865636B626F783A61667465722C0D0A2E752D726164696F3A6166746572207B0D0A20207472616E73666F726D2D6F726967696E3A2063656E7465722063656E7465723B0D0A20';
wwv_flow_imp.g_varchar2_table(804) := '207472616E73666F726D3A207363616C652830293B0D0A20207472616E736974696F6E3A206F70616369747920302E31357320656173652C207472616E73666F726D20302E327320656173653B0D0A7D0D0A2E726F2D636865636B626F783A6163746976';
wwv_flow_imp.g_varchar2_table(805) := '652C0D0A2E726F2D636865636B626F783A6163746976653A6265666F72652C0D0A2E752D636865636B626F783A6163746976653A6265666F72652C0D0A2E752D636865636B626F783A6163746976653A61667465722C0D0A696E7075743A636865636B65';
wwv_flow_imp.g_varchar2_table(806) := '64202B202E752D636865636B626F783A6163746976653A61667465722C0D0A2E752D726164696F3A6163746976653A6265666F72652C0D0A2E752D726164696F3A6163746976653A61667465722C0D0A696E7075743A636865636B6564202B202E752D72';
wwv_flow_imp.g_varchar2_table(807) := '6164696F3A6163746976653A6166746572207B0D0A20207472616E73666F726D3A207363616C6528302E3735293B0D0A7D0D0A2E726F2D636865636B626F782E69732D636865636B65643A6265666F72652C0D0A2E752D636865636B626F782E69732D63';
wwv_flow_imp.g_varchar2_table(808) := '6865636B65643A61667465722C0D0A696E7075743A636865636B6564202B202E752D636865636B626F783A61667465722C0D0A696E7075743A636865636B6564202B202E752D726164696F3A6166746572207B0D0A20207472616E73666F726D3A207363';
wwv_flow_imp.g_varchar2_table(809) := '616C652831293B0D0A7D0D0A2E612D446174655069636B65722D2D6D756C7469706C65202E612D446174655069636B65722D63616C656E6461725469746C65207B0D0A2020626F726465722D626C6F636B2D73746172742D77696474683A20766172282D';
wwv_flow_imp.g_varchar2_table(810) := '2D612D646174657069636B65722D63616C656E6461722D6865616465722D626F726465722D77696474682C20766172282D2D752D626F726465722D772D312C2031707829293B0D0A2020626F726465722D626C6F636B2D73746172742D7374796C653A20';
wwv_flow_imp.g_varchar2_table(811) := '736F6C69643B0D0A2020626F726465722D626C6F636B2D73746172742D636F6C6F723A20766172282D2D612D646174657069636B65722D63616C656E6461722D6865616465722D626F726465722D636F6C6F722C20766172282D2D612D67762D68656164';
wwv_flow_imp.g_varchar2_table(812) := '65722D63656C6C2D626F726465722D636F6C6F7229293B0D0A7D0D0A2E612D446174655069636B65722D63616C656E646172207464203E207370616E207B0D0A2020646973706C61793A20666C65783B0D0A2020616C69676E2D6974656D733A2063656E';
wwv_flow_imp.g_varchar2_table(813) := '7465723B0D0A20206A7573746966792D636F6E74656E743A2063656E7465723B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D612D646174657069636B65722D63616C656E6461722D6461792D666F6E742D73697A652C2076617228';
wwv_flow_imp.g_varchar2_table(814) := '2D2D752D666F6E742D73697A652D6D642C203172656D2929202A2032293B0D0A2020696E6C696E652D73697A653A2063616C6328766172282D2D612D646174657069636B65722D63616C656E6461722D6461792D666F6E742D73697A652C20766172282D';
wwv_flow_imp.g_varchar2_table(815) := '2D752D666F6E742D73697A652D6D642C203172656D2929202A2032293B0D0A7D0D0A2E612D446174655069636B65722D6D6F6E74682C0D0A2E612D446174655069636B65722D796561722C0D0A2E612D446174655069636B65722D74696D65486F757273';
wwv_flow_imp.g_varchar2_table(816) := '2C0D0A2E612D446174655069636B65722D74696D654D696E757465732C0D0A2E612D446174655069636B65722D74696D65416D506D207B0D0A2020706F736974696F6E3A2072656C61746976653B0D0A2020646973706C61793A20677269643B0D0A2020';
wwv_flow_imp.g_varchar2_table(817) := '677269642D74656D706C6174652D61726561733A202273656C656374223B0D0A2020616C69676E2D6974656D733A2063656E7465723B0D0A7D0D0A2E612D446174655069636B65722D6D6F6E74682073656C6563742C0D0A2E612D446174655069636B65';
wwv_flow_imp.g_varchar2_table(818) := '722D796561722073656C6563742C0D0A2E612D446174655069636B65722D74696D65486F7572732073656C6563742C0D0A2E612D446174655069636B65722D74696D654D696E757465732073656C6563742C0D0A2E612D446174655069636B65722D7469';
wwv_flow_imp.g_varchar2_table(819) := '6D65416D506D2073656C656374207B0D0A20206F726465723A206E6F6E653B0D0A2020617070656172616E63653A206E6F6E653B0D0A202070616464696E672D696E6C696E652D656E643A20766172282D2D752D73706163652D352C20312E323572656D';
wwv_flow_imp.g_varchar2_table(820) := '293B0D0A2020677269642D617265613A2073656C6563743B0D0A7D0D0A2E612D446174655069636B65722D6D6F6E74683A61667465722C0D0A2E612D446174655069636B65722D796561723A61667465722C0D0A2E612D446174655069636B65722D7469';
wwv_flow_imp.g_varchar2_table(821) := '6D65486F7572733A61667465722C0D0A2E612D446174655069636B65722D74696D654D696E757465733A61667465722C0D0A2E612D446174655069636B65722D74696D65416D506D3A6166746572207B0D0A2020636F6E74656E743A20225C6630646322';
wwv_flow_imp.g_varchar2_table(822) := '3B0D0A2020666F6E742D66616D696C793A2022466F6E74204150455820536D616C6C223B0D0A2020677269642D617265613A2073656C6563743B0D0A2020646973706C61793A20666C65783B0D0A20206A7573746966792D636F6E74656E743A20666C65';
wwv_flow_imp.g_varchar2_table(823) := '782D656E643B0D0A2020696E7365742D696E6C696E652D656E643A20766172282D2D612D646174657069636B65722D6D6F6E74687069636B65722D73656C6563742D70616464696E672D782C20766172282D2D752D73706163652D312C20302E32357265';
wwv_flow_imp.g_varchar2_table(824) := '6D29293B0D0A2020706F696E7465722D6576656E74733A206E6F6E653B0D0A2020706F736974696F6E3A2072656C61746976653B0D0A7D0D0A2E612D446174655069636B65722D6D6F6E74682073656C6563742C0D0A2E612D446174655069636B65722D';
wwv_flow_imp.g_varchar2_table(825) := '796561722073656C656374207B0D0A20206C696E652D6865696768743A2063616C6328766172282D2D612D646174657069636B65722D6D6F6E74687069636B65722D73656C6563742D666F6E742D73697A652C20766172282D2D752D666F6E742D73697A';
wwv_flow_imp.g_varchar2_table(826) := '652D78732C20302E373572656D2929202A20312E313235293B0D0A7D0D0A2E612D446174655069636B65722D74696D65486F7572732073656C6563742C0D0A2E612D446174655069636B65722D74696D654D696E757465732073656C6563742C0D0A2E61';
wwv_flow_imp.g_varchar2_table(827) := '2D446174655069636B65722D74696D65416D506D2073656C656374207B0D0A20206C696E652D6865696768743A2063616C6328766172282D2D612D646174657069636B65722D74696D657069636B65722D73656C6563742D666F6E742D73697A652C2076';
wwv_flow_imp.g_varchar2_table(828) := '6172282D2D752D666F6E742D73697A652D78732C20302E373572656D2929202A20312E313235293B0D0A7D0D0A2E612D446174655069636B65722D6E6176207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20747261';
wwv_flow_imp.g_varchar2_table(829) := '6E73706172656E743B0D0A20202D2D612D627574746F6E2D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D626F726465722D636F6C';
wwv_flow_imp.g_varchar2_table(830) := '6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D736861646F773A206E6F6E653B0D0A20202D2D612D69636F6E2D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D293B0D0A7D0D0A2E612D446174';
wwv_flow_imp.g_varchar2_table(831) := '655069636B65722D6E61763A686F766572207B0D0A20202D2D612D627574746F6E2D73746174652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A20';
wwv_flow_imp.g_varchar2_table(832) := '202D2D612D627574746F6E2D73746174652D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D627574746F6E2D73746174652D626F726465722D636F6C6F723A207661';
wwv_flow_imp.g_varchar2_table(833) := '72282D2D612D627574746F6E2D686F7665722D626F726465722D636F6C6F72293B0D0A20202D2D612D627574746F6E2D73746174652D736861646F773A20766172282D2D612D627574746F6E2D686F7665722D736861646F77293B0D0A7D0D0A2E612D44';
wwv_flow_imp.g_varchar2_table(834) := '6174655069636B65722D6E61763A616374697665207B0D0A20202D2D612D627574746F6E2D73746174652D6261636B67726F756E642D636F6C6F723A20766172282D2D612D627574746F6E2D6163746976652D6261636B67726F756E642D636F6C6F722C';
wwv_flow_imp.g_varchar2_table(835) := '20766172282D2D612D627574746F6E2D686F7665722D6261636B67726F756E642D636F6C6F7229293B0D0A20202D2D612D627574746F6E2D73746174652D746578742D636F6C6F723A20766172282D2D612D627574746F6E2D6163746976652D74657874';
wwv_flow_imp.g_varchar2_table(836) := '2D636F6C6F722C20766172282D2D612D627574746F6E2D686F7665722D746578742D636F6C6F7229293B0D0A20202D2D612D627574746F6E2D73746174652D626F726465722D636F6C6F723A20766172282D2D612D627574746F6E2D6163746976652D62';
wwv_flow_imp.g_varchar2_table(837) := '6F726465722D636F6C6F722C20766172282D2D612D627574746F6E2D686F7665722D626F726465722D636F6C6F7229293B0D0A20202D2D612D627574746F6E2D73746174652D736861646F773A20766172282D2D612D627574746F6E2D6163746976652D';
wwv_flow_imp.g_varchar2_table(838) := '736861646F772C20766172282D2D612D627574746F6E2D686F7665722D736861646F7729293B0D0A7D0D0A2E612D446174655069636B65722D2D746F646179207B0D0A2020626F726465722D636F6C6F723A207472616E73706172656E743B0D0A202062';
wwv_flow_imp.g_varchar2_table(839) := '61636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A2020626F782D736861646F773A206E6F6E653B0D0A2020636F6C6F723A20766172282D2D75742D6C696E6B2D746578742D636F6C6F722C2063757272656E74436F6C6F7229';
wwv_flow_imp.g_varchar2_table(840) := '3B0D0A7D0D0A2E742D4D6567614D656E75207B0D0A20202D2D612D6D656E752D666F63757365642D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D6D656E752D666F63757365642D746578742D636F6C6F';
wwv_flow_imp.g_varchar2_table(841) := '723A20696E697469616C3B0D0A7D0D0A2E742D4D6567614D656E752D6974656D426F64792E69732D666F6375736564202E742D4D6567614D656E752D6C6162656C2C0D0A2E742D4D6567614D656E752D6974656D426F64793A686F766572202E742D4D65';
wwv_flow_imp.g_varchar2_table(842) := '67614D656E752D6C6162656C207B0D0A2020636F6C6F723A20766172282D2D75742D6C696E6B2D746578742D636F6C6F72293B0D0A7D0D0A2E742D4865616465722D6E6176202E742D4865616465722D6E61762D6C697374207B0D0A20206261636B6772';
wwv_flow_imp.g_varchar2_table(843) := '6F756E642D636F6C6F723A20766172282D2D612D6D656E756261722D6261636B67726F756E642D636F6C6F72293B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E75426172207B0D0A2020626F782D736861646F773A20696E7365742030';
wwv_flow_imp.g_varchar2_table(844) := '2063616C6328766172282D2D612D6D656E756261722D6974656D2D626F726465722D77696474682C20766172282D2D752D626F726465722D772D312C203170782929202A202D3129203020766172282D2D612D6D656E756261722D6974656D2D626F7264';
wwv_flow_imp.g_varchar2_table(845) := '65722D636F6C6F72293B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E754261722D6974656D207B0D0A2020626F726465722D626C6F636B2D73746172742D77696474683A20303B0D0A2020626F726465722D626C6F636B2D656E642D77';
wwv_flow_imp.g_varchar2_table(846) := '696474683A20303B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E754261722D6974656D3A666F6375732D77697468696E207B0D0A20206F75746C696E653A20766172282D2D75742D666F6375732D6F75746C696E652C206175746F2031';
wwv_flow_imp.g_varchar2_table(847) := '707820766172282D2D75742D666F6375732D6F75746C696E652D636F6C6F722C202D7765626B69742D666F6375732D72696E672D636F6C6F7229293B0D0A20206F75746C696E652D6F66667365743A202D3170783B0D0A7D0D0A2E742D4865616465722D';
wwv_flow_imp.g_varchar2_table(848) := '6E6176202E612D4D656E754261722D6974656D202E612D4D656E754261722D6C6162656C207B0D0A20206F75746C696E653A206E6F6E653B0D0A202077686974652D73706163653A206E6F777261703B0D0A20206D696E2D626C6F636B2D73697A653A20';
wwv_flow_imp.g_varchar2_table(849) := '63616C632863616C6328766172282D2D612D6D656E756261722D6974656D2D70616464696E672D792C20766172282D2D752D73706163652D322C20302E3572656D2929202A203229202B20766172282D2D612D6D656E756261722D6974656D2D6C696E65';
wwv_flow_imp.g_varchar2_table(850) := '2D6865696768742C20766172282D2D752D6C696E652D6865696768742D78732C203172656D2929293B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E752D2D73706C6974202E612D4D656E754261722D6C6162656C207B0D0A2020706164';
wwv_flow_imp.g_varchar2_table(851) := '64696E672D696E6C696E652D656E643A20303B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E752D2D73706C6974202E612D4D656E752D7375624D656E75436F6C207B0D0A20202D2D612D6D656E752D69636F6E2D73697A653A20766172';
wwv_flow_imp.g_varchar2_table(852) := '282D2D752D73697A652D31362C203172656D293B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E752D2D63757272656E74207B0D0A20202D2D612D6D656E756261722D6974656D2D666F6E742D7765696768743A20766172282D2D612D62';
wwv_flow_imp.g_varchar2_table(853) := '6173652D666F6E742D7765696768742D626F6C642C20766172282D2D752D666F6E742D7765696768742D626F6C642C2037303029293B0D0A7D0D0A2E742D4865616465722D6E6176202E612D4D656E754261722D6974656D2E69732D666F637573656420';
wwv_flow_imp.g_varchar2_table(854) := '7B0D0A20202D2D612D6D656E756261722D6974656D2D6261636B67726F756E642D636F6C6F723A20766172282D2D612D6D656E756261722D6974656D2D666F63757365642D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D6D656E7562';
wwv_flow_imp.g_varchar2_table(855) := '61722D6974656D2D746578742D636F6C6F723A20766172282D2D612D6D656E756261722D6974656D2D666F63757365642D746578742D636F6C6F72293B0D0A7D0D0A612D73656C656374207B0D0A20202D2D612D636869702D72656D6F76652D70616464';
wwv_flow_imp.g_varchar2_table(856) := '696E673A20766172282D2D752D73697A652D312C20302E3036323572656D293B0D0A7D0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E';
wwv_flow_imp.g_varchar2_table(857) := '742C0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D73656C65637465642C0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D';
wwv_flow_imp.g_varchar2_table(858) := '2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702E69732D73656C6563746564207B0D0A20206261636B67726F756E642D636F6C6F723A2072676261283234372C203234372C203234372C20302E30';
wwv_flow_imp.g_varchar2_table(859) := '38293B0D0A7D0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702C0D0A2E742D547265654E6176202E612D547265655669';
wwv_flow_imp.g_varchar2_table(860) := '65772D6E6F64652D2D746F704C6576656C2E69732D636F6C6C61707369626C65203E202E612D54726565566965772D726F772C0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C20756C207B0D0A202062';
wwv_flow_imp.g_varchar2_table(861) := '61636B67726F756E642D636F6C6F723A2072676261283235352C203235352C203235352C20302E3038293B0D0A2020636F6C6F723A20236666663B0D0A7D0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C657665';
wwv_flow_imp.g_varchar2_table(862) := '6C202E612D54726565566965772D726F772E69732D686F766572207B0D0A20206261636B67726F756E642D636F6C6F723A2072676261283234302C203234302C203234302C20302E3038292021696D706F7274616E743B0D0A7D0D0A2E742D547265654E';
wwv_flow_imp.g_varchar2_table(863) := '6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D686F766572202B202E612D54726565566965772D746F67676C652C0D0A2E742D547265654E6176202E612D5472656556696577';
wwv_flow_imp.g_varchar2_table(864) := '2D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D686F766572202B202E612D54726565566965772D636F6E74656E742C0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576';
wwv_flow_imp.g_varchar2_table(865) := '656C202E612D54726565566965772D726F772E69732D686F766572202B202E612D54726565566965772D746F67676C65202B202E612D54726565566965772D636F6E74656E74207B0D0A2020636F6C6F723A20766172282D2D612D74726565766965772D';
wwv_flow_imp.g_varchar2_table(866) := '6E6F64652D73656C65637465642D746578742D636F6C6F72293B0D0A7D0D0A2E612D54726565566965772D636F6E74656E742E69732D73656C6563746564203E202E6661207B0D0A20202D2D75742D74726565766965772D69636F6E2D6F706163697479';
wwv_flow_imp.g_varchar2_table(867) := '3A20313B0D0A7D0D0A2E742D547265654E61762D2D7374796C65412C0D0A2E742D547265654E61762D2D7374796C6542207B0D0A20202D2D75742D74726565766965772D62616467652D626F726465722D7261646975733A20312E323572656D3B0D0A20';
wwv_flow_imp.g_varchar2_table(868) := '202D2D75742D74726565766965772D62616467652D666F6E742D7765696768743A20766172282D2D612D626173652D666F6E742D7765696768742D73656D69626F6C642C20766172282D2D752D666F6E742D7765696768742D73656D69626F6C642C2035';
wwv_flow_imp.g_varchar2_table(869) := '303029293B0D0A20202D2D75742D74726565766965772D69636F6E2D73697A653A20766172282D2D752D73697A652D32302C20312E323572656D293B0D0A20202D2D75742D74726565766965772D746F706C6576656C2D69636F6E2D636F6E7461696E65';
wwv_flow_imp.g_varchar2_table(870) := '722D77696474683A20766172282D2D752D73697A652D32382C20312E373572656D293B0D0A20202D2D75742D74726565766965772D6E6F64652D69636F6E2D73697A653A20766172282D2D752D73697A652D31362C203172656D293B0D0A20202D2D7574';
wwv_flow_imp.g_varchar2_table(871) := '2D74726565766965772D6E6F64652D69636F6E2D636F6E7461696E65722D77696474683A20766172282D2D75742D74726565766965772D746F706C6576656C2D69636F6E2D636F6E7461696E65722D77696474682C20766172282D2D752D73697A652D32';
wwv_flow_imp.g_varchar2_table(872) := '382C20312E373572656D29293B0D0A20202D2D75742D74726565766965772D6E6F64652D696E64656E743A20766172282D2D752D73706163652D302C203072656D293B0D0A20202D2D75742D74726565766965772D6C6561662D6E6F64652D696E64656E';
wwv_flow_imp.g_varchar2_table(873) := '743A20766172282D2D752D73706163652D325F352C20302E36323572656D293B0D0A20202D2D75742D74726565766965772D746F706C6576656C2D6C6561662D70616464696E672D793A20766172282D2D752D73706163652D302C203072656D293B0D0A';
wwv_flow_imp.g_varchar2_table(874) := '20202D2D612D74726565766965772D6E6F64652D70616464696E672D793A20766172282D2D752D73706163652D325F352C20302E36323572656D293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F6465';
wwv_flow_imp.g_varchar2_table(875) := '2D2D746F704C6576656C20756C2C0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C20756C207B0D0A20202D2D612D74726565766965772D6E6F64652D70616464696E672D793A2076';
wwv_flow_imp.g_varchar2_table(876) := '6172282D2D752D73706163652D332C20302E373572656D293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C207B0D0A2020626F726465722D626C6F636B2D656E643A2076';
wwv_flow_imp.g_varchar2_table(877) := '6172282D2D752D626F726465722D772D312C203170782920736F6C69642072676261283235352C203235352C203235352C20302E31293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F70';
wwv_flow_imp.g_varchar2_table(878) := '4C6576656C2E69732D636F6C6C61707369626C65207B0D0A2020636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D746578742D636F6C6F72293B0D0A7D0D0A2E742D547265654E61762D2D7374796C654120';
wwv_flow_imp.g_varchar2_table(879) := '2E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702C0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F';
wwv_flow_imp.g_varchar2_table(880) := '704C6576656C20756C207B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D636F6C6F72293B0D0A2020636F6C6F723A20766172282D2D61';
wwv_flow_imp.g_varchar2_table(881) := '2D74726565766965772D6E6F64652D73656C65637465642D746578742D636F6C6F72293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D72';
wwv_flow_imp.g_varchar2_table(882) := '6F772E69732D63757272656E742D2D746F70202E612D54726565566965772D726F772E69732D73656C65637465642C0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C20756C202E61';
wwv_flow_imp.g_varchar2_table(883) := '2D54726565566965772D726F772E69732D73656C6563746564207B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D6261636B67726F756E642D636F6C6F72293B0D0A';
wwv_flow_imp.g_varchar2_table(884) := '2020636F6C6F723A20766172282D2D612D74726565766965772D6E6F64652D73656C65637465642D746578742D636F6C6F72293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576';
wwv_flow_imp.g_varchar2_table(885) := '656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702C0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69';
wwv_flow_imp.g_varchar2_table(886) := '732D63757272656E742D2D746F70207E20756C202E612D54726565566965772D726F77207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D70616C657474652D7072696D6172792920766172282D2D752D73697A652D342C';
wwv_flow_imp.g_varchar2_table(887) := '20302E323572656D29203020303B0D0A7D0D0A2E752D52544C202E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D';
wwv_flow_imp.g_varchar2_table(888) := '746F702C0D0A2E752D52544C202E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70207E20756C202E612D54';
wwv_flow_imp.g_varchar2_table(889) := '726565566965772D726F77207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D70616C657474652D7072696D617279292063616C6328766172282D2D752D73697A652D342C20302E323572656D29202A202D312920302030';
wwv_flow_imp.g_varchar2_table(890) := '3B0D0A7D0D0A2E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702E69732D666F63757365642C0D0A2E742D';
wwv_flow_imp.g_varchar2_table(891) := '547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70207E20756C202E612D54726565566965772D726F772E69732D66';
wwv_flow_imp.g_varchar2_table(892) := '6F6375736564207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D70616C657474652D7072696D6172792920766172282D2D752D73697A652D342C20302E323572656D29203020302C20302030203020766172282D2D752D';
wwv_flow_imp.g_varchar2_table(893) := '626F726465722D772D312C203170782920766172282D2D75742D70616C657474652D7072696D6172792920696E7365743B0D0A7D0D0A2E752D52544C202E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F';
wwv_flow_imp.g_varchar2_table(894) := '704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702E69732D666F63757365642C0D0A2E752D52544C202E742D547265654E61762D2D7374796C6541202E612D54726565566965772D6E6F64652D2D746F704C';
wwv_flow_imp.g_varchar2_table(895) := '6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70207E20756C202E612D54726565566965772D726F772E69732D666F6375736564207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D7574';
wwv_flow_imp.g_varchar2_table(896) := '2D70616C657474652D7072696D617279292063616C6328766172282D2D752D73697A652D342C20302E323572656D29202A202D3129203020302C20302030203020766172282D2D752D626F726465722D772D312C203170782920766172282D2D75742D70';
wwv_flow_imp.g_varchar2_table(897) := '616C657474652D7072696D6172792920696E7365743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542203E20756C207B0D0A20207472616E736974696F6E3A206D617267696E20766172282D2D75742D6C61796F75742D7472616E736974696F';
wwv_flow_imp.g_varchar2_table(898) := '6E2C20302E31732920656173653B0D0A20206D617267696E3A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A7D0D0A4061742D726F6F74202E6A732D6E6176436F6C6C61707365642026207B0D0A20202D2D612D747265657669';
wwv_flow_imp.g_varchar2_table(899) := '65772D6E6F64652D70616464696E672D793A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A2020203E20756C207B0D0A202020206D617267696E3A20303B0D0A20207D0D0A7D0D0A2E742D547265654E61762D2D7374796C654220';
wwv_flow_imp.g_varchar2_table(900) := '2E612D54726565566965772D6E6F6465207B0D0A20206D617267696E2D626C6F636B2D73746172743A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A20206D617267696E2D626C6F636B2D656E643A20766172282D2D752D7370';
wwv_flow_imp.g_varchar2_table(901) := '6163652D312C20302E323572656D293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C207B0D0A20206D617267696E2D696E6C696E652D73746172743A20766172282D2D75';
wwv_flow_imp.g_varchar2_table(902) := '2D73706163652D312C20302E323572656D293B0D0A20206D617267696E2D696E6C696E652D656E643A20766172282D2D752D73706163652D312C20302E323572656D293B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D5472656556';
wwv_flow_imp.g_varchar2_table(903) := '6965772D6E6F64652D2D746F704C6576656C20756C207B0D0A20206261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D74';
wwv_flow_imp.g_varchar2_table(904) := '6F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702C0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D';
wwv_flow_imp.g_varchar2_table(905) := '726F772E69732D63757272656E742D2D746F702E69732D73656C6563746564207B0D0A20206261636B67726F756E642D636F6C6F723A20233030363838633B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E';
wwv_flow_imp.g_varchar2_table(906) := '6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F70202B202E612D54726565566965772D746F67676C652C0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D';
wwv_flow_imp.g_varchar2_table(907) := '6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702E69732D73656C6563746564202B202E612D54726565566965772D746F67676C65207B0D0A2020636F6C6F723A20236666663B0D0A7D';
wwv_flow_imp.g_varchar2_table(908) := '0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F772E69732D63757272656E742D2D746F702E69732D73656C6563746564202B202E612D547265';
wwv_flow_imp.g_varchar2_table(909) := '65566965772D746F67676C652C0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D636F6E74656E742E69732D63757272656E742D2D746F70207B0D0A';
wwv_flow_imp.g_varchar2_table(910) := '2020636F6C6F723A20236666663B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D636F6E74656E742E69732D63757272656E742D2D746F70';
wwv_flow_imp.g_varchar2_table(911) := '2E69732D686F766572207B0D0A2020636F6C6F723A20236666662021696D706F7274616E743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54726565566965772D6E6F64652D2D746F704C6576656C202E612D5472656556696577';
wwv_flow_imp.g_varchar2_table(912) := '2D726F772E69732D63757272656E742D2D746F702E69732D686F766572207B0D0A20206261636B67726F756E642D636F6C6F723A20233030366339312021696D706F7274616E743B0D0A7D0D0A2E742D547265654E61762D2D7374796C6542202E612D54';
wwv_flow_imp.g_varchar2_table(913) := '726565566965772D6E6F64652D2D746F704C6576656C202E612D54726565566965772D726F77207B0D0A2020626F726465722D7261646975733A20766172282D2D752D7261646975732D736D2C20302E323572656D293B0D0A7D0D0A2E612D4952522D64';
wwv_flow_imp.g_varchar2_table(914) := '69616C6F672D2D646F776E6C6F61642C0D0A2E612D4952522D6469616C6F672D2D737562736372697074696F6E207B0D0A20202D2D612D69636F6E6C6973742D6974656D2D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D70';
wwv_flow_imp.g_varchar2_table(915) := '6F6E656E742D746F6F6C6261722D6261636B67726F756E642D636F6C6F722C207267626128302C20302C20302C20302E30323529293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D746578742D636F6C6F723A20766172282D2D75742D636F6D';
wwv_flow_imp.g_varchar2_table(916) := '706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D686F7665722D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D63';
wwv_flow_imp.g_varchar2_table(917) := '6F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D686F7665722D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D69636F';
wwv_flow_imp.g_varchar2_table(918) := '6E6C6973742D6974656D2D73656C65637465642D746578742D636F6C6F723A20766172282D2D612D69636F6E6C6973742D6974656D2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D73656C656374';
wwv_flow_imp.g_varchar2_table(919) := '65642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D69636F6E6C6973742D6974656D2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A7D0D0A2E612D4952522D6469616C6F672D2D646F776E6C6F6164202E612D49';
wwv_flow_imp.g_varchar2_table(920) := '636F6E4C6973742D6974656D2C0D0A2E612D4952522D6469616C6F672D2D737562736372697074696F6E202E612D49636F6E4C6973742D6974656D207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D636F6D706F6E656E';
wwv_flow_imp.g_varchar2_table(921) := '742D696E6E65722D626F726465722D636F6C6F722920302063616C6328766172282D2D752D626F726465722D772D312C2031707829202A202D3129203020303B0D0A7D0D0A2E612D4952522D6469616C6F672D2D646F776E6C6F6164202E612D49636F6E';
wwv_flow_imp.g_varchar2_table(922) := '4C6973742D6974656D2E69732D73656C65637465642C0D0A2E612D4952522D6469616C6F672D2D737562736372697074696F6E202E612D49636F6E4C6973742D6974656D2E69732D73656C6563746564207B0D0A2020626F782D736861646F773A20696E';
wwv_flow_imp.g_varchar2_table(923) := '73657420766172282D2D75742D70616C657474652D7072696D61727929203020766172282D2D752D626F726465722D772D322C2032707829203020303B0D0A7D0D0A2E612D4952522D69636F6E4C6973742D6974656D202B202E612D4952522D69636F6E';
wwv_flow_imp.g_varchar2_table(924) := '4C6973742D6974656D207B0D0A2020626F726465722D696E6C696E652D73746172742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F72293B0D0A7D0D0A2E612D4952522D726164696F4963';
wwv_flow_imp.g_varchar2_table(925) := '6F6E4C697374207B0D0A20202D2D612D69636F6E6C6973742D6974656D2D6261636B67726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746F6F6C6261722D6261636B67726F756E642D636F6C6F722C207267626128302C';
wwv_flow_imp.g_varchar2_table(926) := '20302C20302C20302E30323529293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A20202D2D612D69636F6E';
wwv_flow_imp.g_varchar2_table(927) := '6C6973742D6974656D2D686F7665722D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D686F7665722D6261636B67';
wwv_flow_imp.g_varchar2_table(928) := '726F756E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D73656C65637465642D746578742D636F6C6F723A20766172282D2D61';
wwv_flow_imp.g_varchar2_table(929) := '2D69636F6E6C6973742D6974656D2D686F7665722D746578742D636F6C6F72293B0D0A20202D2D612D69636F6E6C6973742D6974656D2D73656C65637465642D6261636B67726F756E642D636F6C6F723A20766172282D2D612D69636F6E6C6973742D69';
wwv_flow_imp.g_varchar2_table(930) := '74656D2D686F7665722D6261636B67726F756E642D636F6C6F72293B0D0A7D0D0A2E612D4952522D726164696F49636F6E4C6973742D6974656D202B202E612D4952522D726164696F49636F6E4C6973742D6974656D207B0D0A2020626F726465722D69';
wwv_flow_imp.g_varchar2_table(931) := '6E6C696E652D73746172742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F72293B0D0A7D0D0A2E612D4952522D726164696F49636F6E4C6973742D6974656D20696E7075745B747970653D';
wwv_flow_imp.g_varchar2_table(932) := '726164696F5D202B206C6162656C207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F722920302063616C6328766172282D2D752D626F726465722D77';
wwv_flow_imp.g_varchar2_table(933) := '2D312C2031707829202A202D3129203020303B0D0A7D0D0A2E612D4952522D726164696F49636F6E4C6973742D6974656D20696E7075745B747970653D726164696F5D3A636865636B6564202B206C6162656C207B0D0A2020626F782D736861646F773A';
wwv_flow_imp.g_varchar2_table(934) := '20696E73657420766172282D2D75742D70616C657474652D7072696D61727929203020766172282D2D752D626F726465722D772D322C2032707829203020303B0D0A7D0D0A2E612D4952522D6469616C6F67496E666F3A66697273742D6368696C64207B';
wwv_flow_imp.g_varchar2_table(935) := '0D0A2020626F726465722D626C6F636B2D656E642D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D696E6E65722D626F726465722D636F6C6F72293B0D0A7D0D0A2E612D49472D627574746F6E2E612D49472D627574746F6E2D2D636F';
wwv_flow_imp.g_varchar2_table(936) := '6E74726F6C732C0D0A2E612D4952522D627574746F6E2E612D4952522D627574746F6E2D2D636F6E74726F6C73207B0D0A20202D2D612D627574746F6E2D6261636B67726F756E642D636F6C6F723A20726762612832322C2032312C2031392C20302E30';
wwv_flow_imp.g_varchar2_table(937) := '38293B0D0A7D0D0A2E612D4952522D6469616C6F67526F772D2D6865616465722C0D0A2E612D4952522D6469616C6F674C6973742061207B0D0A2020636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D63';
wwv_flow_imp.g_varchar2_table(938) := '6F6C6F72293B0D0A7D0D0A2E612D4952522D6469616C6F674C697374207B0D0A2020626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A7D0D0A2E612D4952522D686967686C6967';
wwv_flow_imp.g_varchar2_table(939) := '687450726576696577207B0D0A2020626F782D736861646F773A20696E73657420766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F722920302030203020766172282D2D752D626F726465722D772D312C20317078293B0D0A7D';
wwv_flow_imp.g_varchar2_table(940) := '0D0A2E612D4952522D686561646572207B0D0A20206261636B67726F756E642D636F6C6F723A20236661666166613B0D0A7D0D0A2E612D4952522D6865616465723A686F766572207B0D0A20206261636B67726F756E642D636F6C6F723A202366326632';
wwv_flow_imp.g_varchar2_table(941) := '66323B0D0A7D0D0A2E612D4952522D6865616465722E69732D6163746976652C0D0A2E612D47562D6865616465722E69732D616374697665207B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D6D656E752D6261636B67726F';
wwv_flow_imp.g_varchar2_table(942) := '756E642D636F6C6F72293B0D0A2020636F6C6F723A20766172282D2D612D6D656E752D746578742D636F6C6F72293B0D0A7D0D0A2E612D4952522D6865616465722D2D67726F7570207B0D0A20206261636B67726F756E642D636F6C6F723A2023663566';
wwv_flow_imp.g_varchar2_table(943) := '3566353B0D0A7D0D0A2E612D4952522D736F72745769646765742D7365617263684C6162656C3A6265666F7265207B0D0A2020636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A7D0D0A';
wwv_flow_imp.g_varchar2_table(944) := '2E612D4952522D736F72745769646765742D736561726368203E202E612D4952522D736F72745769646765742D7365617263684669656C645B747970653D2274657874225D207B0D0A2020636F6C6F723A20766172282D2D612D6669656C642D696E7075';
wwv_flow_imp.g_varchar2_table(945) := '742D73746174652D746578742D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D746578742D636F6C6F7229293B0D0A20206261636B67726F756E642D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D7374617465';
wwv_flow_imp.g_varchar2_table(946) := '2D6261636B67726F756E642D636F6C6F722C20766172282D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F7229293B0D0A7D0D0A2E612D47562D7461626C652074682E612D47562D636F6E74726F6C427265616B4865616465';
wwv_flow_imp.g_varchar2_table(947) := '72207B0D0A20206261636B67726F756E642D636F6C6F723A20236635663566353B0D0A2020626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A2020636F6C6F723A20766172282D';
wwv_flow_imp.g_varchar2_table(948) := '2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D73617665645265706F72742C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D7361';
wwv_flow_imp.g_varchar2_table(949) := '7665645265706F7274207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233343363437383B0D0A20202D2D612D7265706F72742D636F6E74726F6C73';
wwv_flow_imp.g_varchar2_table(950) := '2D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234441453045343B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D7365617263682C0D0A2E612D49472D636F6E74726F6C732D69';
wwv_flow_imp.g_varchar2_table(951) := '74656D2D2D7365617263682C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D7365617263682C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D736561726368207B0D0A20202D2D612D7265706F72742D636F6E7472';
wwv_flow_imp.g_varchar2_table(952) := '6F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233439383038393B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F';
wwv_flow_imp.g_varchar2_table(953) := '6C6F723A20234442453645373B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D66696C7465722C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D66696C7465722C0D0A2E612D4952522D7265706F727453756D6D';
wwv_flow_imp.g_varchar2_table(954) := '6172792D6974656D2D2D66696C7465722C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D66696C746572207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D';
wwv_flow_imp.g_varchar2_table(955) := '636F6C6F723A20233744393136373B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234535453945313B0D0A7D0D0A2E612D49472D7265706F727453';
wwv_flow_imp.g_varchar2_table(956) := '756D6D6172792D6974656D2D2D636F6E74726F6C427265616B2C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D636F6E74726F6C427265616B2C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D636F6E74726F6C4272';
wwv_flow_imp.g_varchar2_table(957) := '65616B2C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D636F6E74726F6C427265616B207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20';
wwv_flow_imp.g_varchar2_table(958) := '233631384241353B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234446453845443B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D';
wwv_flow_imp.g_varchar2_table(959) := '6974656D2D2D67726F757042792C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D67726F757042792C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D67726F757042792C0D0A2E612D4952522D636F6E74726F6C732D';
wwv_flow_imp.g_varchar2_table(960) := '6974656D2D2D67726F75704279207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233631384241353B0D0A20202D2D612D7265706F72742D636F6E74';
wwv_flow_imp.g_varchar2_table(961) := '726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234446453845443B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D6167677265676174652C0D0A2E612D49472D636F6E';
wwv_flow_imp.g_varchar2_table(962) := '74726F6C732D6974656D2D2D6167677265676174652C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D6167677265676174652C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D616767726567617465207B0D0A2020';
wwv_flow_imp.g_varchar2_table(963) := '2D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233631384241353B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F76';
wwv_flow_imp.g_varchar2_table(964) := '65722D6261636B67726F756E642D636F6C6F723A20234446453845443B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D686967686C696768742C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D686967686C6967';
wwv_flow_imp.g_varchar2_table(965) := '68742C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D686967686C696768742C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D686967686C69676874207B0D0A20202D2D612D7265706F72742D636F6E74726F6C73';
wwv_flow_imp.g_varchar2_table(966) := '2D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20234431383433333B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F72';
wwv_flow_imp.g_varchar2_table(967) := '3A20234636453644363B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D666C6173686261636B2C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D666C6173686261636B2C0D0A2E612D4952522D7265706F727453';
wwv_flow_imp.g_varchar2_table(968) := '756D6D6172792D6974656D2D2D666C6173686261636B2C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D666C6173686261636B207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261';
wwv_flow_imp.g_varchar2_table(969) := '636B67726F756E642D636F6C6F723A20233443343133383B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234442443944373B0D0A7D0D0A2E612D49';
wwv_flow_imp.g_varchar2_table(970) := '472D7265706F727453756D6D6172792D6974656D2D2D63686172742C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D63686172742C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D63686172742C0D0A2E612D495252';
wwv_flow_imp.g_varchar2_table(971) := '2D636F6E74726F6C732D6974656D2D2D6368617274207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233631384241353B0D0A20202D2D612D726570';
wwv_flow_imp.g_varchar2_table(972) := '6F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234446453845443B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D7069766F742C0D0A2E612D4947';
wwv_flow_imp.g_varchar2_table(973) := '2D636F6E74726F6C732D6974656D2D2D7069766F742C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D7069766F742C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D7069766F74207B0D0A20202D2D612D7265706F';
wwv_flow_imp.g_varchar2_table(974) := '72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233443343133383B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D6261636B67';
wwv_flow_imp.g_varchar2_table(975) := '726F756E642D636F6C6F723A20234442443944373B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D696E76616C696453657474696E67732C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D696E76616C69645365';
wwv_flow_imp.g_varchar2_table(976) := '7474696E67732C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D696E76616C696453657474696E67732C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D696E76616C696453657474696E6773207B0D0A20202D2D61';
wwv_flow_imp.g_varchar2_table(977) := '2D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233846384638463B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D686F7665722D';
wwv_flow_imp.g_varchar2_table(978) := '6261636B67726F756E642D636F6C6F723A20234539453945393B0D0A7D0D0A2E612D49472D7265706F727453756D6D6172792D6974656D2D2D696E61637469766553657474696E67732C0D0A2E612D49472D636F6E74726F6C732D6974656D2D2D696E61';
wwv_flow_imp.g_varchar2_table(979) := '637469766553657474696E67732C0D0A2E612D4952522D7265706F727453756D6D6172792D6974656D2D2D696E61637469766553657474696E67732C0D0A2E612D4952522D636F6E74726F6C732D6974656D2D2D696E61637469766553657474696E6773';
wwv_flow_imp.g_varchar2_table(980) := '207B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162656C2D69636F6E2D6261636B67726F756E642D636F6C6F723A20233846384638463B0D0A20202D2D612D7265706F72742D636F6E74726F6C732D63656C6C2D6C6162';
wwv_flow_imp.g_varchar2_table(981) := '656C2D686F7665722D6261636B67726F756E642D636F6C6F723A20234539453945393B0D0A7D0D0A2E612D47562D7461626C65202E612D47562D63656C6C2E69732D616374697665207B0D0A20206261636B67726F756E642D636F6C6F723A2023653665';
wwv_flow_imp.g_varchar2_table(982) := '3665363B0D0A7D0D0A2E612D47562D2D656469744D6F6465202E612D47562D726F772E69732D726561646F6E6C79202E612D47562D63656C6C2C0D0A2E612D47562D2D656469744D6F6465202E612D47562D63656C6C2E69732D726561646F6E6C79207B';
wwv_flow_imp.g_varchar2_table(983) := '0D0A20206261636B67726F756E642D636F6C6F723A20236632663266323B0D0A2020636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A7D0D0A2E612D47562D63656C6C202E612D47562D';
wwv_flow_imp.g_varchar2_table(984) := '636F6C756D6E4974656D20696E7075743A6E6F74285B747970653D22726164696F225D293A6E6F74285B747970653D22636865636B626F78225D293A666F6375732C0D0A2E612D47562D63656C6C202E612D47562D636F6C756D6E4974656D2073656C65';
wwv_flow_imp.g_varchar2_table(985) := '63745B73697A653D2731275D3A666F637573207B0D0A20206261636B67726F756E642D636F6C6F723A20236666663B0D0A7D0D0A2E612D436869702D72656D6F7665207B0D0A20206D617267696E2D696E6C696E652D656E643A2063616C632876617228';
wwv_flow_imp.g_varchar2_table(986) := '2D2D612D636869702D6C6162656C2D73706163696E672C20766172282D2D752D73706163652D312C20302E323572656D2929202F2032293B0D0A7D0D0A612D776F726B666C6F772D6469616772616D202E612D546F6F6C626172207B0D0A2020626C6F63';
wwv_flow_imp.g_varchar2_table(987) := '6B2D73697A653A20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D29293B0D0A7D0D0A612D776F726B666C6F772D6469616772616D20746578745B6A';
wwv_flow_imp.g_varchar2_table(988) := '6F696E742D73656C6563746F723D22676C797068225D207B0D0A2020666F6E742D7765696768743A20766172282D2D75742D6469616772616D2D69636F6E2D666F6E742D7765696768742C20363030293B0D0A7D0D0A612D776F726B666C6F772D646961';
wwv_flow_imp.g_varchar2_table(989) := '6772616D202E612D546F6F6C6261722D2D73696D706C65202E612D546F6F6C6261722D67726F7570202E612D427574746F6E207B0D0A20202D2D612D627574746F6E2D626F726465722D77696474683A20756E7365743B0D0A20202D2D612D627574746F';
wwv_flow_imp.g_varchar2_table(990) := '6E2D626F726465722D636F6C6F723A207472616E73706172656E743B0D0A20202D2D612D627574746F6E2D73746174652D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D0D0A612D776F726B666C6F772D6469616772';
wwv_flow_imp.g_varchar2_table(991) := '616D202E612D546F6F6C6261722D2D73696D706C65202E612D546F6F6C6261722D67726F7570202E612D427574746F6E3A686F766572207B0D0A2020626F726465722D636F6C6F723A20766172282D2D612D627574746F6E2D73746174652D626F726465';
wwv_flow_imp.g_varchar2_table(992) := '722D636F6C6F722C20766172282D2D612D627574746F6E2D747970652D626F726465722D636F6C6F722C20766172282D2D612D627574746F6E2D626F726465722D636F6C6F722929293B0D0A7D0D0A2E742D526567696F6E2D2D6E6F50616464696E6720';
wwv_flow_imp.g_varchar2_table(993) := '2E612D546F6F6C6261722D67726F7570207B0D0A20206D617267696E2D626C6F636B2D73746172743A20766172282D2D612D746F6F6C6261722D6974656D2D73706163696E672C20766172282D2D752D73706163652D322C20302E3572656D29293B0D0A';
wwv_flow_imp.g_varchar2_table(994) := '7D0D0A2E742D526567696F6E2D2D6E6F50616464696E67202E612D546F6F6C6261722D67726F75703A6C6173742D6368696C64202E612D546F6F6C6261722D6974656D3A6C6173742D6368696C64207B0D0A20206D617267696E2D696E6C696E652D656E';
wwv_flow_imp.g_varchar2_table(995) := '643A20766172282D2D612D746F6F6C6261722D6974656D2D73706163696E672C20766172282D2D752D73706163652D322C20302E3572656D29293B0D0A7D0D0A2E742D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A20206D';
wwv_flow_imp.g_varchar2_table(996) := '61782D626C6F636B2D73697A653A20766172282D2D752D73697A652D3634302C20343072656D293B0D0A7D0D0A2E692D683234302E742D526567696F6E2D2D6E6F50616464696E67202E742D526567696F6E2D626F6479202E612D576F726B666C6F7741';
wwv_flow_imp.g_varchar2_table(997) := '7070207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3234302C20313572656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D737061';
wwv_flow_imp.g_varchar2_table(998) := '63652D31322C203372656D2929293B0D0A7D0D0A2E692D683332302E742D526567696F6E2D2D6E6F50616464696E67202E742D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A2063616C6328';
wwv_flow_imp.g_varchar2_table(999) := '766172282D2D752D73697A652D3332302C20323072656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929293B0D0A7D0D0A2E692D6834';
wwv_flow_imp.g_varchar2_table(1000) := '38302E742D526567696F6E2D2D6E6F50616464696E67202E742D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3438302C20333072656D2920';
wwv_flow_imp.g_varchar2_table(1001) := '2D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929293B0D0A7D0D0A2E692D683634302E742D526567696F6E2D2D6E6F50616464696E67202E74';
wwv_flow_imp.g_varchar2_table(1002) := '2D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3634302C20343072656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261';
wwv_flow_imp.g_varchar2_table(1003) := '722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929293B0D0A7D0D0A2E692D68323430202E742D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A20';
wwv_flow_imp.g_varchar2_table(1004) := '63616C6328766172282D2D752D73697A652D3234302C20313572656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929202D2028766172';
wwv_flow_imp.g_varchar2_table(1005) := '282D2D75742D726567696F6E2D626F64792D70616464696E672D792C20766172282D2D752D73706163652D342C203172656D2929202A203229293B0D0A7D0D0A2E692D68333230202E742D526567696F6E2D626F6479202E612D576F726B666C6F774170';
wwv_flow_imp.g_varchar2_table(1006) := '70207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3332302C20323072656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163';
wwv_flow_imp.g_varchar2_table(1007) := '652D31322C203372656D2929202D2028766172282D2D75742D726567696F6E2D626F64792D70616464696E672D792C20766172282D2D752D73706163652D342C203172656D2929202A203229293B0D0A7D0D0A2E692D68343830202E742D526567696F6E';
wwv_flow_imp.g_varchar2_table(1008) := '2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3438302C20333072656D29202D20766172282D2D75742D6469616772616D2D746F6F6C6261722D626C6F636B';
wwv_flow_imp.g_varchar2_table(1009) := '2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929202D2028766172282D2D75742D726567696F6E2D626F64792D70616464696E672D792C20766172282D2D752D73706163652D342C203172656D2929202A203229293B0D0A7D';
wwv_flow_imp.g_varchar2_table(1010) := '0D0A2E692D68363430202E742D526567696F6E2D626F6479202E612D576F726B666C6F77417070207B0D0A2020626C6F636B2D73697A653A2063616C6328766172282D2D752D73697A652D3634302C20343072656D29202D20766172282D2D75742D6469';
wwv_flow_imp.g_varchar2_table(1011) := '616772616D2D746F6F6C6261722D626C6F636B2D73697A652C20766172282D2D752D73706163652D31322C203372656D2929202D2028766172282D2D75742D726567696F6E2D626F64792D70616464696E672D792C20766172282D2D752D73706163652D';
wwv_flow_imp.g_varchar2_table(1012) := '342C203172656D2929202A203229293B0D0A7D0D0A3A726F6F74207B0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D7072696D6172793A20766172282D2D75742D636F6D706F6E656E742D746578742D64656661756C742D636F6C6F7229';
wwv_flow_imp.g_varchar2_table(1013) := '3B0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D7365636F6E646172793A20766172282D2D75742D636F6D706F6E656E742D746578742D6D757465642D636F6C6F72293B0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D62';
wwv_flow_imp.g_varchar2_table(1014) := '72616E643A20766172282D2D75742D70616C657474652D7072696D6172792D74657874293B0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D64616E6765723A20766172282D2D75742D70616C657474652D64616E6765722D74657874293B';
wwv_flow_imp.g_varchar2_table(1015) := '0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D7761726E696E673A20766172282D2D75742D70616C657474652D7761726E696E672D74657874293B0D0A20202D2D6F6A2D636F72652D746578742D636F6C6F722D737563636573733A2076';
wwv_flow_imp.g_varchar2_table(1016) := '6172282D2D75742D70616C657474652D737563636573732D74657874293B0D0A20202D2D6F6A2D636F72652D69636F6E2D73697A652D6C673A20766172282D2D752D73697A652D32342C20312E3572656D293B0D0A20202D2D6F6A2D636F72652D69636F';
wwv_flow_imp.g_varchar2_table(1017) := '6E2D73697A652D736D3A20766172282D2D752D73697A652D31362C203172656D293B0D0A20202D2D6F6A2D636F72652D646976696465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F72293B0D0A2020';
wwv_flow_imp.g_varchar2_table(1018) := '2D2D6F6A2D636F72652D646976696465722D6D617267696E3A20766172282D2D752D73706163652D322C20302E3572656D293B0D0A20202D2D6F6A2D636F72652D666F6375732D626F726465722D636F6C6F723A20766172282D2D75742D666F6375732D';
wwv_flow_imp.g_varchar2_table(1019) := '6F75746C696E652D636F6C6F72293B0D0A20202D2D6F6A2D636F6C6F722D737065637472756D2D626F726465722D636F6C6F723A20236363636363633B0D0A20202D2D6F6A2D706F7075702D62672D636F6C6F723A20766172282D2D612D6D656E752D62';
wwv_flow_imp.g_varchar2_table(1020) := '61636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D636F72652D62672D636F6C6F722D686F7665723A20766172282D2D612D6D656E752D666F63757365642D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D636F72652D';
wwv_flow_imp.g_varchar2_table(1021) := '626F782D736861646F773A20766172282D2D75742D736861646F772D736D293B0D0A20202D2D6F6A2D6C696E6B2D746578742D636F6C6F723A20766172282D2D75742D6C696E6B2D746578742D636F6C6F72293B0D0A20202D2D6F6A2D746578742D6669';
wwv_flow_imp.g_varchar2_table(1022) := '656C642D62672D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D746578742D6669656C642D626F726465722D636F6C6F723A20766172282D2D612D6669656C642D';
wwv_flow_imp.g_varchar2_table(1023) := '696E7075742D626F726465722D636F6C6F72293B0D0A20202D2D6F6A2D746578742D6669656C642D746578742D636F6C6F723A20766172282D2D612D6669656C642D696E7075742D746578742D636F6C6F72293B0D0A20202D2D6F6A2D636F6C6C656374';
wwv_flow_imp.g_varchar2_table(1024) := '696F6E2D667265652D73706163652D62672D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D636F6C6C656374696F6E2D6865616465722D62672D636F6C6F723A2076';
wwv_flow_imp.g_varchar2_table(1025) := '6172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D636F6C6C656374696F6E2D626F726465722D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D626F726465722D636F6C6F';
wwv_flow_imp.g_varchar2_table(1026) := '72293B0D0A20202D2D6F6A2D636F6C6C656374696F6E2D62672D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D6261636B67726F756E642D636F6C6F72293B0D0A20202D2D6F6A2D707269766174652D67616E74742D6D696C6573746F';
wwv_flow_imp.g_varchar2_table(1027) := '6E652D62672D636F6C6F723A20766172282D2D752D636F6C6F722D3135293B0D0A20202D2D6F6A2D707269766174652D67616E74742D7461736B2D62672D636F6C6F723A20766172282D2D752D636F6C6F722D31293B0D0A20202D2D6F6A2D7072697661';
wwv_flow_imp.g_varchar2_table(1028) := '74652D67616E74742D7461736B2D70726F67726573732D62672D636F6C6F723A20766172282D2D752D636F6C6F722D31293B0D0A20202D2D6F6A2D627574746F6E2D6F75746C696E65642D6368726F6D652D62672D636F6C6F722D686F7665723A207661';
wwv_flow_imp.g_varchar2_table(1029) := '72282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D6F6A2D627574746F6E2D6F75746C696E65642D6368726F6D652D626F726465722D636F6C6F722D686F7665723A20766172282D2D75742D70616C657474652D7072696D617279';
wwv_flow_imp.g_varchar2_table(1030) := '293B0D0A20202D2D6F6A2D627574746F6E2D6F75746C696E65642D6368726F6D652D746578742D636F6C6F722D686F7665723A20766172282D2D75742D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D6F6A2D62757474';
wwv_flow_imp.g_varchar2_table(1031) := '6F6E2D626F726465726C6573732D6368726F6D652D62672D636F6C6F722D686F7665723A20766172282D2D75742D70616C657474652D7072696D617279293B0D0A20202D2D6F6A2D627574746F6E2D626F726465726C6573732D6368726F6D652D746578';
wwv_flow_imp.g_varchar2_table(1032) := '742D636F6C6F722D686F7665723A20766172282D2D75742D70616C657474652D7072696D6172792D636F6E7472617374293B0D0A20202D2D6F6A2D68656164696E672D746578742D636F6C6F723A20766172282D2D75742D636F6D706F6E656E742D7465';
wwv_flow_imp.g_varchar2_table(1033) := '78742D7469746C652D636F6C6F72293B0D0A7D0D0A0D0A626F64792C202E742D426F64792C202E742D426F64792D6D61696E207B206261636B67726F756E642D636F6C6F723A20234633463646422021696D706F7274616E743B207D0D0A2E742D486561';
wwv_flow_imp.g_varchar2_table(1034) := '6465722C202E742D4865616465722D6272616E64696E67207B206261636B67726F756E643A20233134323633462021696D706F7274616E743B20636F6C6F723A20234646464646462021696D706F7274616E743B207D0D0A2E742D426F64792D6E61762C';
wwv_flow_imp.g_varchar2_table(1035) := '202E742D547265654E6176207B206261636B67726F756E642D636F6C6F723A20233045314132422021696D706F7274616E743B207D0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C2E69732D73656C65';
wwv_flow_imp.g_varchar2_table(1036) := '63746564203E202E612D54726565566965772D636F6E74656E742C0D0A2E742D547265654E6176202E612D54726565566965772D6E6F64652D2D746F704C6576656C3A686F766572203E202E612D54726565566965772D636F6E74656E74207B20626163';
wwv_flow_imp.g_varchar2_table(1037) := '6B67726F756E642D636F6C6F723A20233331354639452021696D706F7274616E743B20636F6C6F723A20234646464646462021696D706F7274616E743B207D0D0A2E742D427574746F6E2D2D686F742C202E742D427574746F6E2D2D7072696D61727920';
wwv_flow_imp.g_varchar2_table(1038) := '7B206261636B67726F756E642D636F6C6F723A20233331354639452021696D706F7274616E743B20626F726465722D636F6C6F723A20233331354639452021696D706F7274616E743B207D';
wwv_flow_imp_shared.create_theme_file(
 p_id=>wwv_flow_imp.id(19459617821221558086)
,p_theme_id=>42
,p_file_name=>'19459617316790558079.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261201174507Z')
,p_updated_on=>wwv_flow_imp.dz('20261201174507Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(19418602339449545972)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(19418606904226545985)
,p_build_option_name=>'Feature: Access Control'
,p_static_id=>'feature-access-control'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:oflPhSoxb6RLGIrI0NPG8HuaDVyLNnJobFXxm8ThcXA'
,p_feature_identifier=>'APPLICATION_ACCESS_CONTROL'
,p_build_option_comment=>'Incorporate role based user authentication within your application and manage username mappings to application roles.'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(19418607049192545985)
,p_build_option_name=>'Feature: Activity Reporting'
,p_static_id=>'feature-activity-reporting'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:lzgblhVTHdsLZ2SVZQtKCpccbHJ-NIdtYcemlW_ATts'
,p_feature_identifier=>'APPLICATION_ACTIVITY_REPORTING'
,p_build_option_comment=>'Include numerous reports and charts on end user activity.'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(19418602674665545973)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145626Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'PNR PeopleHub'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201175139Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(42263304936496818008)
,p_plug_name=>'Department Headcount'
,p_static_id=>'department-headcount'
,p_title=>'Department Headcount'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261201170957Z')
,p_updated_on=>wwv_flow_imp.dz('20261201170958Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(42263305041017818009)
,p_region_id=>wwv_flow_imp.id(42263304936496818008)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261201170957Z')
,p_updated_on=>wwv_flow_imp.dz('20261201170958Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(42263305175787818010)
,p_chart_id=>wwv_flow_imp.id(42263305041017818009)
,p_static_id=>'headcount'
,p_seq=>10
,p_name=>'Headcount'
,p_data_source_type=>'SQL'
,p_data_source=>'SELECT department_name, headcount FROM pnr_dept_headcount_v'
,p_items_value_column_name=>'HEADCOUNT'
,p_items_label_column_name=>'DEPARTMENT_NAME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261201170958Z')
,p_updated_on=>wwv_flow_imp.dz('20261201170958Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(42263305284130818011)
,p_chart_id=>wwv_flow_imp.id(42263305041017818009)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261201170958Z')
,p_updated_on=>wwv_flow_imp.dz('20261201170958Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(42263305360280818012)
,p_chart_id=>wwv_flow_imp.id(42263305041017818009)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261201170958Z')
,p_updated_on=>wwv_flow_imp.dz('20261201170958Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418627284823546044)
,p_plug_name=>'PNR PeopleHub'
,p_static_id=>'pnr-peoplehub'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(42263305440072818013)
,p_name=>'Recent Employee Records '
,p_static_id=>'recent-employee-records'
,p_title=>'Recent Employee Records '
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT employee_code, full_name, department_name, designation_title, office_city, status',
'FROM pnr_employee_v',
'ORDER BY employee_id ASC',
'FETCH FIRST 5 ROWS ONLY'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263305769661818016)
,p_query_column_id=>3
,p_column_alias=>'DEPARTMENT_NAME'
,p_column_display_sequence=>30
,p_column_heading=>'Department Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263305836236818017)
,p_query_column_id=>4
,p_column_alias=>'DESIGNATION_TITLE'
,p_column_display_sequence=>40
,p_column_heading=>'Designation Title'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263305505895818014)
,p_query_column_id=>1
,p_column_alias=>'EMPLOYEE_CODE'
,p_column_display_sequence=>10
,p_column_heading=>'Employee Code'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263305640742818015)
,p_query_column_id=>2
,p_column_alias=>'FULL_NAME'
,p_column_display_sequence=>20
,p_column_heading=>'Full Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263305916146818018)
,p_query_column_id=>5
,p_column_alias=>'OFFICE_CITY'
,p_column_display_sequence=>50
,p_column_heading=>'Office City'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(42263306030205818019)
,p_query_column_id=>6
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_column_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201171424Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(42263304730324818006)
,p_plug_name=>'Workforce Overview '
,p_static_id=>'workforce-overview'
,p_title=>'Workforce Overview'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Active Employees'' AS title, TO_CHAR(total_employees) AS subtitle, ''fa-users'' AS icon_css FROM pnr_hr_summary_v',
'UNION ALL',
'SELECT ''Present Today'', TO_CHAR(present_today) || '' ('' || TO_CHAR(attendance_rate_pct) || ''%)'', ''fa-check-circle'' FROM pnr_hr_summary_v',
'UNION ALL',
'SELECT ''On Leave Today'', TO_CHAR(on_leave_today), ''fa-calendar-o'' FROM pnr_hr_summary_v',
'UNION ALL',
'SELECT ''Active Projects'', TO_CHAR(active_projects), ''fa-briefcase'' FROM pnr_hr_summary_v'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261201170957Z')
,p_updated_on=>wwv_flow_imp.dz('20261201175139Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(42263304805347818007)
,p_region_id=>wwv_flow_imp.id(42263304730324818006)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'TITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'SUBTITLE'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICON_CSS'
,p_icon_css_classes=>'fa'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261201175139Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Employees'
,p_alias=>'EMPLOYEES'
,p_step_title=>'Employees'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418877830195546627)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418869311280546598)
,p_plug_name=>'Employees'
,p_static_id=>'employees'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_EMPLOYEES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19418869450946546598)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_EMPLOYEE_ID:\#EMPLOYEE_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_internal_uid=>19418869450946546598
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418875707478546623)
,p_db_column_name=>'CREATED_AT'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Created At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418873467540546614)
,p_db_column_name=>'DEPT_ID'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Dept'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418854802778546229)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418873847210546616)
,p_db_column_name=>'DESIGNATION_ID'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Designation'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418855588422546231)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418872656858546612)
,p_db_column_name=>'EMAIL'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Email'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418871051802546606)
,p_db_column_name=>'EMPLOYEE_CODE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Employee Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418870633294546603)
,p_db_column_name=>'EMPLOYEE_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Employee ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418871402464546607)
,p_db_column_name=>'FIRST_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'First Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418874930495546620)
,p_db_column_name=>'HIRE_DATE'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Hire Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418871821231546609)
,p_db_column_name=>'LAST_NAME'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Last Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418874148044546617)
,p_db_column_name=>'LOCATION_ID'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Location'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856295184546232)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418874537305546619)
,p_db_column_name=>'MANAGER_ID'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Manager'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418872225407546610)
,p_db_column_name=>'NAME'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418873048589546613)
,p_db_column_name=>'PHONE'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Phone'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145632Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418875329905546621)
,p_db_column_name=>'STATUS'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418876125137546624)
,p_db_column_name=>'UPDATED_AT'
,p_display_order=>15
,p_column_identifier=>'O'
,p_column_label=>'Updated At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419233617135550462)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'EMPLOYEE_CODE:FIRST_NAME:LAST_NAME:NAME:EMAIL:PHONE:DEPT_ID:DESIGNATION_ID:LOCATION_ID:MANAGER_ID:HIRE_DATE:STATUS:CREATED_AT:UPDATED_AT'
,p_sort_column_1=>'EMPLOYEE_CODE'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418876523489546626)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418869311280546598)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19418876943227546626)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19418869311280546598)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19418877351932546627)
,p_event_id=>wwv_flow_imp.id(19418876943227546626)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19418869311280546598)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145633Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Employee'
,p_alias=>'EMPLOYEE'
,p_page_mode=>'MODAL'
,p_step_title=>'Employee'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(19418609028505545988)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201154406Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418864491793546242)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418851647894546225)
,p_plug_name=>'Employee'
,p_static_id=>'employee'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_EMPLOYEES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418864891407546243)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418864491793546242)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19418865307881546243)
,p_button_id=>wwv_flow_imp.id(19418864891407546243)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418866647677546245)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19418864491793546242)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_EMPLOYEE_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418865859425546244)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19418864491793546242)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_EMPLOYEE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145633Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418866271060546245)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19418864491793546242)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_EMPLOYEE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418858347794546235)
,p_name=>'P3_CREATED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Created At'
,p_source=>'CREATED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418854722923546229)
,p_name=>'P3_DEPT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Dept'
,p_source=>'DEPT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_DEPARTMENTS.NAME'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418855420558546231)
,p_name=>'P3_DESIGNATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Designation'
,p_source=>'DESIGNATION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_DESIGNATIONS.TITLE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418853907047546228)
,p_name=>'P3_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418852350142546227)
,p_name=>'P3_EMPLOYEE_CODE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Employee Code'
,p_source=>'EMPLOYEE_CODE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418851978911546226)
,p_name=>'P3_EMPLOYEE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Employee ID'
,p_source=>'EMPLOYEE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418852751789546227)
,p_name=>'P3_FIRST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'First Name'
,p_source=>'FIRST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418857527253546234)
,p_name=>'P3_HIRE_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Hire Date'
,p_source=>'HIRE_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418853159751546228)
,p_name=>'P3_LAST_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Last Name'
,p_source=>'LAST_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418856185432546232)
,p_name=>'P3_LOCATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Location'
,p_source=>'LOCATION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_LOCATIONS.CITY'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418856899442546233)
,p_name=>'P3_MANAGER_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Manager'
,p_source=>'MANAGER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418853560620546228)
,p_name=>'P3_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_query_only=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Name'
,p_source=>'NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>110
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201154406Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418854302112546229)
,p_name=>'P3_PHONE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Phone'
,p_source=>'PHONE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>25
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418857978993546235)
,p_name=>'P3_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418859180633546236)
,p_name=>'P3_UPDATED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_item_source_plug_id=>wwv_flow_imp.id(19418851647894546225)
,p_prompt=>'Updated At'
,p_source=>'UPDATED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19418858708557546236)
,p_validation_name=>'P3_CREATED_AT must be timestamp'
,p_static_id=>'p3-created-at-must-be-timestamp'
,p_validation_sequence=>130
,p_validation=>'P3_CREATED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19418858347794546235)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19418859589395546237)
,p_validation_name=>'P3_UPDATED_AT must be timestamp'
,p_static_id=>'p3-updated-at-must-be-timestamp'
,p_validation_sequence=>140
,p_validation=>'P3_UPDATED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19418859180633546236)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418867816394546246)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19418867816394546246
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418867062066546245)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(19418851647894546225)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Employee'
,p_static_id=>'initialize-form-employee'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>19418867062066546245
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418867462478546246)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418851647894546225)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Employee'
,p_static_id=>'process-form-employee'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418867462478546246
,p_created_on=>wwv_flow_imp.dz('20261201145629Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145629Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Departments'
,p_alias=>'DEPARTMENTS'
,p_step_title=>'Departments'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418904961336547473)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418899751017547454)
,p_plug_name=>'Departments'
,p_static_id=>'departments'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_DEPARTMENTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19418899868616547454)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_DEPT_ID:\#DEPT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_internal_uid=>19418899868616547454
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418901925337547462)
,p_db_column_name=>'CODE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418903180216547468)
,p_db_column_name=>'CREATED_AT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Created At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418901190221547459)
,p_db_column_name=>'DEPT_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Dept ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418902335527547464)
,p_db_column_name=>'LOCATION_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Location'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856295184546232)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418902715683547466)
,p_db_column_name=>'MANAGER_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Manager'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418901570016547461)
,p_db_column_name=>'NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419254490754550490)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NAME:CODE:LOCATION_ID:MANAGER_ID:CREATED_AT'
,p_sort_column_1=>'NAME'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418903555121547471)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418899751017547454)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19418904084380547471)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19418899751017547454)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19418904490559547472)
,p_event_id=>wwv_flow_imp.id(19418904084380547471)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19418899751017547454)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Department'
,p_alias=>'DEPARTMENT'
,p_page_mode=>'MODAL'
,p_step_title=>'Department'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(19418609028505545988)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145639Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418895613808547449)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418890723739547439)
,p_plug_name=>'Department'
,p_static_id=>'department'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_DEPARTMENTS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418896019766547450)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418895613808547449)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19418896505927547450)
,p_button_id=>wwv_flow_imp.id(19418896019766547450)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418897835950547452)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19418895613808547449)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_DEPT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418897021379547451)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19418895613808547449)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_DEPT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418897454262547451)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19418895613808547449)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_DEPT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418891819885547443)
,p_name=>'P5_CODE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Code'
,p_source=>'CODE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418893021247547445)
,p_name=>'P5_CREATED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Created At'
,p_source=>'CREATED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418891082811547441)
,p_name=>'P5_DEPT_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Dept ID'
,p_source=>'DEPT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418892253895547443)
,p_name=>'P5_LOCATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Location'
,p_source=>'LOCATION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_LOCATIONS.CITY'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418892670631547444)
,p_name=>'P5_MANAGER_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Manager'
,p_source=>'MANAGER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418891443393547442)
,p_name=>'P5_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_item_source_plug_id=>wwv_flow_imp.id(19418890723739547439)
,p_prompt=>'Name'
,p_source=>'NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19418893438467547445)
,p_validation_name=>'P5_CREATED_AT must be timestamp'
,p_static_id=>'p5-created-at-must-be-timestamp'
,p_validation_sequence=>50
,p_validation=>'P5_CREATED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19418893021247547445)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418899064665547453)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19418899064665547453
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418898285460547452)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(19418890723739547439)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Department'
,p_static_id=>'initialize-form-department'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>19418898285460547452
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418898612148547452)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418890723739547439)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Department'
,p_static_id=>'process-form-department'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418898612148547452
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Attendance'
,p_alias=>'ATTENDANCE'
,p_step_title=>'Attendance'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418907444330547479)
,p_plug_name=>'Attendance'
,p_static_id=>'attendance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_ATTENDANCE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418909306571547492)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418908814066547489)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261201145641Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418910331032547495)
,p_name=>'ATTENDANCE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ATTENDANCE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Attendance ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418913526813547507)
,p_name=>'CHECK_IN'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHECK_IN'
,p_data_type=>'TIMESTAMP_TZ'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Check In'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418914581668547511)
,p_name=>'CHECK_OUT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHECK_OUT'
,p_data_type=>'TIMESTAMP_TZ'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Check Out'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418918496845547526)
,p_name=>'CREATED_AT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_AT'
,p_data_type=>'TIMESTAMP_TZ'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Created At'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418911572295547499)
,p_name=>'EMPLOYEE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Employee'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(19418856915576546233)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418915549960547515)
,p_name=>'HOURS_WORKED'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'HOURS_WORKED'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Hours Worked'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418917477740547522)
,p_name=>'SOURCE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SOURCE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Source'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418916473426547519)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(19418912525947547503)
,p_name=>'WORK_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'WORK_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Work Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(19418907524943547482)
,p_internal_uid=>19418907524943547482
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_add_authorization_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_update_authorization_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_delete_authorization_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(19418908342675547487)
,p_interactive_grid_id=>wwv_flow_imp.id(19418907524943547482)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(19418908424028547487)
,p_report_id=>wwv_flow_imp.id(19418908342675547487)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418909859029547494)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(19418909306571547492)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418911017448547498)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(19418910331032547495)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418912045824547502)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(19418911572295547499)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418913007906547507)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(19418912525947547503)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418914025003547510)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(19418913526813547507)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418915091186547514)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(19418914581668547511)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418915978142547518)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(19418915549960547515)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418916969535547522)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(19418916473426547519)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418917999181547526)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(19418917477740547522)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(19418918904823547530)
,p_view_id=>wwv_flow_imp.id(19418908424028547487)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(19418918496845547526)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418920226444547533)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418919439852547531)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418907444330547479)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Attendance - Save Interactive Grid Data'
,p_static_id=>'attendance-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418919439852547531
,p_created_on=>wwv_flow_imp.dz('20261201145642Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145642Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Leave Requests'
,p_alias=>'LEAVE-REQUESTS'
,p_step_title=>'Leave Requests'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418952873630548395)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418945219628548368)
,p_plug_name=>'Leave Requests'
,p_static_id=>'leave-requests'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_LEAVE_REQUESTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19418945368293548368)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:RP:P8_REQUEST_ID:\#REQUEST_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_internal_uid=>19418945368293548368
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418949914106548387)
,p_db_column_name=>'APPLIED_AT'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Applied At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418950350964548388)
,p_db_column_name=>'APPROVER_ID'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Approver'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418948759611548382)
,p_db_column_name=>'DAYS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Days'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418951139279548392)
,p_db_column_name=>'DECIDED_AT'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Decided At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418950703217548390)
,p_db_column_name=>'DECISION_NOTES'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Decision Notes'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418947061161548375)
,p_db_column_name=>'EMPLOYEE_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Employee'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418948362930548380)
,p_db_column_name=>'END_DATE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'End Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418947401647548377)
,p_db_column_name=>'LEAVE_TYPE_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Leave Type'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418932464760548354)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418949145402548383)
,p_db_column_name=>'REASON'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418946675016548372)
,p_db_column_name=>'REQUEST_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Request ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418947861673548379)
,p_db_column_name=>'START_DATE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Start Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418949585530548385)
,p_db_column_name=>'STATUS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419268710930550517)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'EMPLOYEE_ID:LEAVE_TYPE_ID:START_DATE:END_DATE:DAYS:REASON:STATUS:APPLIED_AT:APPROVER_ID:DECISION_NOTES:DECIDED_AT'
,p_sort_column_1=>'EMPLOYEE_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418951552625548393)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418945219628548368)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:8::'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19418951997288548394)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19418945219628548368)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19418952337090548394)
,p_event_id=>wwv_flow_imp.id(19418951997288548394)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19418945219628548368)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Leave Request'
,p_alias=>'LEAVE-REQUEST'
,p_page_mode=>'MODAL'
,p_step_title=>'Leave Request'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(19418609028505545988)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145648Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418941108579548364)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418931299272548352)
,p_plug_name=>'Leave Request'
,p_static_id=>'leave-request'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_LEAVE_REQUESTS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418941589061548365)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418941108579548364)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19418942019633548365)
,p_button_id=>wwv_flow_imp.id(19418941589061548365)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418943327058548366)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19418941108579548364)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P8_REQUEST_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418942590462548365)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19418941108579548364)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P8_REQUEST_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418942910098548366)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19418941108579548364)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P8_REQUEST_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418935062165548359)
,p_name=>'P8_APPLIED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Applied At'
,p_source=>'APPLIED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418935887730548360)
,p_name=>'P8_APPROVER_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Approver'
,p_source=>'APPROVER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418933881384548357)
,p_name=>'P8_DAYS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Days'
,p_source=>'DAYS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418936747188548361)
,p_name=>'P8_DECIDED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Decided At'
,p_source=>'DECIDED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418936382039548360)
,p_name=>'P8_DECISION_NOTES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Decision Notes'
,p_source=>'DECISION_NOTES'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418931965858548354)
,p_name=>'P8_EMPLOYEE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Employee'
,p_source=>'EMPLOYEE_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418933452384548357)
,p_name=>'P8_END_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'End Date'
,p_source=>'END_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418932346978548354)
,p_name=>'P8_LEAVE_TYPE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Leave Type'
,p_source=>'LEAVE_TYPE_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_LEAVE_TYPES.NAME'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418934237390548357)
,p_name=>'P8_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Reason'
,p_source=>'REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418931558336548353)
,p_name=>'P8_REQUEST_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Request ID'
,p_source=>'REQUEST_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418933088001548356)
,p_name=>'P8_START_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Start Date'
,p_source=>'START_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418934612132548358)
,p_name=>'P8_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_item_source_plug_id=>wwv_flow_imp.id(19418931299272548352)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19418935475682548359)
,p_validation_name=>'P8_APPLIED_AT must be timestamp'
,p_static_id=>'p8-applied-at-must-be-timestamp'
,p_validation_sequence=>80
,p_validation=>'P8_APPLIED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19418935062165548359)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19418937197718548361)
,p_validation_name=>'P8_DECIDED_AT must be timestamp'
,p_static_id=>'p8-decided-at-must-be-timestamp'
,p_validation_sequence=>110
,p_validation=>'P8_DECIDED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19418936747188548361)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418944509703548367)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19418944509703548367
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418943756253548366)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(19418931299272548352)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Leave Request'
,p_static_id=>'initialize-form-leave-request'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>19418943756253548366
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418944125019548366)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418931299272548352)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Leave Request'
,p_static_id=>'process-form-leave-request'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418944125019548366
,p_created_on=>wwv_flow_imp.dz('20261201145650Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145650Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Projects'
,p_alias=>'PROJECTS'
,p_step_title=>'Projects'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418978822162549181)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418972510700549154)
,p_plug_name=>'Projects'
,p_static_id=>'projects'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_PROJECTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19418972631238549154)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:RP:P10_PROJECT_ID:\#PROJECT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_internal_uid=>19418972631238549154
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418977134191549177)
,p_db_column_name=>'BUDGET'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Budget'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418975148593549165)
,p_db_column_name=>'CLIENT'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Client'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418974312580549161)
,p_db_column_name=>'CODE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418975951484549170)
,p_db_column_name=>'END_DATE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'End Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418976767365549174)
,p_db_column_name=>'MANAGER_ID'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Manager'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418974733057549163)
,p_db_column_name=>'NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418973969641549158)
,p_db_column_name=>'PROJECT_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Project ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418975589460549168)
,p_db_column_name=>'START_DATE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Start Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19418976357707549172)
,p_db_column_name=>'STATUS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419285504596550536)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CODE:NAME:CLIENT:START_DATE:END_DATE:STATUS:MANAGER_ID:BUDGET'
,p_sort_column_1=>'CODE'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418977581578549179)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418972510700549154)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:10::'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19418977951826549179)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19418972510700549154)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19418978348567549180)
,p_event_id=>wwv_flow_imp.id(19418977951826549179)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19418972510700549154)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Project'
,p_alias=>'PROJECT'
,p_page_mode=>'MODAL'
,p_step_title=>'Project'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(19418609028505545988)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145656Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418968313920549148)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418961703807549137)
,p_plug_name=>'Project'
,p_static_id=>'project'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_PROJECTS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418968793481549148)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19418968313920549148)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19418969276890549149)
,p_button_id=>wwv_flow_imp.id(19418968793481549148)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418970528646549150)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19418968313920549148)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P10_PROJECT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418969725630549149)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19418968313920549148)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10_PROJECT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418970189748549150)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19418968313920549148)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10_PROJECT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418965212034549144)
,p_name=>'P10_BUDGET'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Budget'
,p_source=>'BUDGET'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418963233969549140)
,p_name=>'P10_CLIENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Client'
,p_source=>'CLIENT'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418962476254549139)
,p_name=>'P10_CODE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Code'
,p_source=>'CODE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418964029026549141)
,p_name=>'P10_END_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'End Date'
,p_source=>'END_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418964882872549143)
,p_name=>'P10_MANAGER_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Manager'
,p_source=>'MANAGER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418962871093549139)
,p_name=>'P10_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Name'
,p_source=>'NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418962062142549138)
,p_name=>'P10_PROJECT_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Project ID'
,p_source=>'PROJECT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418963642406549140)
,p_name=>'P10_START_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Start Date'
,p_source=>'START_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418964466864549142)
,p_name=>'P10_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_item_source_plug_id=>wwv_flow_imp.id(19418961703807549137)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418971825112549152)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19418971825112549152
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418970996436549150)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(19418961703807549137)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Project'
,p_static_id=>'initialize-form-project'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>19418970996436549150
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418971477353549151)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418961703807549137)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Project'
,p_static_id=>'process-form-project'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418971477353549151
,p_created_on=>wwv_flow_imp.dz('20261201145658Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145658Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Payroll'
,p_alias=>'PAYROLL1'
,p_step_title=>'Payroll'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419015973943549979)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419008766927549959)
,p_plug_name=>'Payroll'
,p_static_id=>'payroll'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_PAYROLL'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419008884073549959)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:RP:P12_PAYROLL_ID:\#PAYROLL_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(19418609028505545988)
,p_internal_uid=>19419008884073549959
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419011879984549969)
,p_db_column_name=>'ALLOWANCES'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Allowances'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419011469802549968)
,p_db_column_name=>'BASIC'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Basic'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419012695781549971)
,p_db_column_name=>'DEDUCTIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Deductions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419010663395549965)
,p_db_column_name=>'EMPLOYEE_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Employee'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419012218379549970)
,p_db_column_name=>'GROSS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Gross'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419013481595549974)
,p_db_column_name=>'NET'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Net'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419010202582549963)
,p_db_column_name=>'PAYROLL_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Payroll ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419011050767549967)
,p_db_column_name=>'PAY_MONTH'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Pay Month'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419014231991549976)
,p_db_column_name=>'PROCESSED_AT'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Processed At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419013820915549975)
,p_db_column_name=>'STATUS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419013014692549973)
,p_db_column_name=>'TAX'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Tax'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419298791556550554)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'EMPLOYEE_ID:PAY_MONTH:BASIC:ALLOWANCES:GROSS:DEDUCTIONS:TAX:NET:STATUS:PROCESSED_AT'
,p_sort_column_1=>'EMPLOYEE_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419014607193549978)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419008766927549959)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:12::'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419015086675549978)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19419008766927549959)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419015435638549978)
,p_event_id=>wwv_flow_imp.id(19419015086675549978)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419008766927549959)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Payroll'
,p_alias=>'PAYROLL'
,p_page_mode=>'MODAL'
,p_step_title=>'Payroll'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(19418609028505545988)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145704Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419004652165549955)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418996220590549947)
,p_plug_name=>'Payroll'
,p_static_id=>'payroll'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_PAYROLL'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419005096655549956)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419004652165549955)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19419005503905549956)
,p_button_id=>wwv_flow_imp.id(19419005096655549956)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419006894116549957)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19419004652165549955)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P12_PAYROLL_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419006058171549957)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19419004652165549955)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P12_PAYROLL_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419006477935549957)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19419004652165549955)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P12_PAYROLL_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418998119278549950)
,p_name=>'P12_ALLOWANCES'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Allowances'
,p_source=>'ALLOWANCES'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418997722863549950)
,p_name=>'P12_BASIC'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Basic'
,p_source=>'BASIC'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418998982728549951)
,p_name=>'P12_DEDUCTIONS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Deductions'
,p_source=>'DEDUCTIONS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418996953473549949)
,p_name=>'P12_EMPLOYEE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Employee'
,p_source=>'EMPLOYEE_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'PNR_EMPLOYEES.EMPLOYEE_CODE'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418998588063549950)
,p_name=>'P12_GROSS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Gross'
,p_source=>'GROSS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418999728889549952)
,p_name=>'P12_NET'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Net'
,p_source=>'NET'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418996500778549948)
,p_name=>'P12_PAYROLL_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Payroll ID'
,p_source=>'PAYROLL_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418997338852549949)
,p_name=>'P12_PAY_MONTH'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Pay Month'
,p_source=>'PAY_MONTH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>7
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419000540733549952)
,p_name=>'P12_PROCESSED_AT'
,p_source_data_type=>'TIMESTAMP_TZ'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Processed At'
,p_source=>'PROCESSED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419000176230549952)
,p_name=>'P12_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418999313427549951)
,p_name=>'P12_TAX'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_item_source_plug_id=>wwv_flow_imp.id(19418996220590549947)
,p_prompt=>'Tax'
,p_source=>'TAX'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19419000902491549953)
,p_validation_name=>'P12_PROCESSED_AT must be timestamp'
,p_static_id=>'p12-processed-at-must-be-timestamp'
,p_validation_sequence=>100
,p_validation=>'P12_PROCESSED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(19419000540733549952)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419008091424549958)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19419008091424549958
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419007222899549957)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(19418996220590549947)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Payroll'
,p_static_id=>'initialize-form-payroll'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>19419007222899549957
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419007624332549958)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19418996220590549947)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Payroll'
,p_static_id=>'process-form-payroll'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19419007624332549958
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145706Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Approvals'
,p_alias=>'APPROVALS'
,p_step_title=>'Approvals'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145706Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419018474129549983)
,p_plug_name=>'Approvals'
,p_static_id=>'approvals'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_APPROVALS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419018549005549983)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419018549005549983
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419020912013550226)
,p_db_column_name=>'APPROVAL_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Approval ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419022185285550231)
,p_db_column_name=>'APPROVER_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Approver'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419024207351550239)
,p_db_column_name=>'CREATED_AT'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Created At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419023870783550237)
,p_db_column_name=>'DECIDED_AT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Decided At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419022997885550234)
,p_db_column_name=>'DECISION'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Decision'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419021772863550230)
,p_db_column_name=>'ENTITY_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Entity ID'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419021385754550228)
,p_db_column_name=>'ENTITY_TYPE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Entity Type'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419023310700550236)
,p_db_column_name=>'NOTES'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Notes'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419022505387550233)
,p_db_column_name=>'WORKFLOW_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Workflow ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419314006830550578)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ENTITY_TYPE:APPROVER_ID:WORKFLOW_ID:DECISION:NOTES:DECIDED_AT:CREATED_AT'
,p_sort_column_1=>'ENTITY_TYPE'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419024989436550240)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145709Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Audit Logs'
,p_alias=>'AUDIT-LOGS'
,p_step_title=>'Audit Logs'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145709Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419026680327550244)
,p_plug_name=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PNR_AUDIT_LOGS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419026761099550244)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419026761099550244
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419230805514550453)
,p_db_column_name=>'ACTION'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Action'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419029612635550448)
,p_db_column_name=>'ACTOR_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Actor'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(19418856915576546233)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419029229510550446)
,p_db_column_name=>'AUDIT_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Audit ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419231615354550456)
,p_db_column_name=>'CHANGED_AT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Changed At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419230469098550452)
,p_db_column_name=>'ENTITY_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Entity ID'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419030049342550450)
,p_db_column_name=>'ENTITY_TYPE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Entity Type'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419231216031550455)
,p_db_column_name=>'MASKED_CHANGE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Masked Change'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419321357714550590)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ACTOR_ID:ENTITY_TYPE:ACTION:MASKED_CHANGE:CHANGED_AT'
,p_sort_column_1=>'ACTOR_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419232351522550459)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145711Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145711Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'PNR PeopleHub - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261201145626Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19418619510445546003)
,p_plug_name=>'PNR PeopleHub'
,p_static_id=>'pnr-peoplehub'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19418621319240546038)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19418619510445546003)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418620487263546037)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19418619510445546003)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418621081181546038)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19418619510445546003)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19418620015010546037)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19418619510445546003)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418625987244546042)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418625987244546042
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418625554159546041)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>19418625554159546041
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418621829733546039)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418621829733546039
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(19418623147790546040)
,p_page_process_id=>wwv_flow_imp.id(19418621829733546039)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(19418623696854546040)
,p_page_process_id=>wwv_flow_imp.id(19418621829733546039)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(19418622543974546039)
,p_page_process_id=>wwv_flow_imp.id(19418621829733546039)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19418624173794546040)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19418624173794546040
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(19418625105527546041)
,p_page_process_id=>wwv_flow_imp.id(19418624173794546040)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(19418624639110546041)
,p_page_process_id=>wwv_flow_imp.id(19418624173794546040)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261201145627Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145627Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419455637753550965)
,p_plug_name=>'Access Control'
,p_static_id=>'access-control'
,p_parent_plug_id=>wwv_flow_imp.id(19419455207697550964)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419459986804550974)
,p_plug_name=>'Access Control Actions'
,p_static_id=>'access-control-actions'
,p_parent_plug_id=>wwv_flow_imp.id(19419455637753550965)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(19419453116840550961)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419456490877550966)
,p_plug_name=>'ACL Information'
,p_static_id=>'acl-information'
,p_parent_plug_id=>wwv_flow_imp.id(19419455637753550965)
,p_region_css_classes=>'margin-sm'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--noIcon:t-Alert--warning:t-Alert--accessibleHeading'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_acl_scope varchar2(45);',
'begin',
'    l_acl_scope := apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' );',
'',
'    if l_acl_scope = ''ALL_USERS'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ALL_USERS'');',
'    elsif l_acl_scope = ''ACL_ONLY'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_ONLY'');',
'    else',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_VALUE_INVALID'', l_acl_scope);',
'    end if;',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419454839124550964)
,p_plug_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_parent_plug_id=>wwv_flow_imp.id(19419454424979550963)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(19419449768713550956)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419448915064550954)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(19418603053093545974)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419454424979550963)
,p_plug_name=>'Column 1'
,p_static_id=>'column-1'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419455207697550964)
,p_plug_name=>'Column 2'
,p_static_id=>'column-2'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19419456842440550966)
,p_name=>'User Counts Report'
,p_static_id=>'user-counts-report'
,p_parent_plug_id=>wwv_flow_imp.id(19419455637753550965)
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select r.role_name,',
'       (select count(*)',
'          from apex_appl_acl_user_roles ur',
'         where r.role_id = ur.role_id) user_count,',
'       r.role_id',
'  from apex_appl_acl_roles r',
' where r.application_id = :APP_ID',
' group by r.role_name, r.role_id',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2103942766914282568
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419458335609550972)
,p_query_column_id=>3
,p_column_alias=>'ROLE_ID'
,p_column_display_sequence=>3
,p_column_heading=>'Role Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419457516007550970)
,p_query_column_id=>1
,p_column_alias=>'ROLE_NAME'
,p_column_display_sequence=>1
,p_column_heading=>'Role Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419457922682550971)
,p_query_column_id=>2
,p_column_alias=>'USER_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'User Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419456021899550965)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419455637753550965)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Add User'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:RP,10022::'
,p_icon_css_classes=>'fa-user-plus'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419459086761550973)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(19419456021899550965)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419459421077550974)
,p_event_id=>wwv_flow_imp.id(19419459086761550973)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419456842440550966)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Activity Dashboard'
,p_alias=>'ACTIVITY-DASHBOARD'
,p_page_mode=>'MODAL'
,p_step_title=>'Activity Dashboard'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419333488033550610)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419332650369550610)
,p_plug_name=>'Hourly Page Events'
,p_static_id=>'hourly-page-events'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19419332711758550610)
,p_region_id=>wwv_flow_imp.id(19419332650369550610)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_time_axis_type=>'enabled'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19419334744645550613)
,p_chart_id=>wwv_flow_imp.id(19419332711758550610)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with nw as (',
'    -- APEX_ACTIVITY_LOG uses dates; convert system time to local time zone.',
'    select from_tz( cast( sysdate as timestamp ), to_char( systimestamp, ''TZR'' ) ) at local as tm from sys.dual',
'),',
'window as (',
'    select',
'         trunc(nw.tm - ((level-1)/24),''HH'') start_tm,',
'         trunc(nw.tm - ((level-2)/24),''HH'') end_tm,',
'         trunc(sysdate-((level-1)/24),''HH'') log_start_tm,',
'         trunc(sysdate-((level-2)/24),''HH'') log_end_tm',
'    from nw',
'    connect by level <= round( 24 * ( 1/24/60/60 * nvl(:P10010_TIMEFRAME,1) ) )',
')',
'select w.start_tm log_time,',
'       ( select count(*)',
'           from apex_activity_log l',
'          where l.flow_id = :app_id',
'            and l.time_stamp between w.log_start_tm and w.log_end_tm ) as value',
'from window w',
'order by 1'))
,p_max_row_count=>350
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LOG_TIME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419335936149550615)
,p_chart_id=>wwv_flow_imp.id(19419332711758550610)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_type=>'datetime-short'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'on'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419335346941550614)
,p_chart_id=>wwv_flow_imp.id(19419332711758550610)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19419333370398550610)
,p_name=>'Latest Activity'
,p_static_id=>'latest-activity'
,p_template=>4075786578761660127
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc       as username,',
'       max(time_stamp) as last_activity',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'   and userid_lc  is not null',
' group by userid_lc',
' order by 2 desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No activities found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419344933716550645)
,p_query_column_id=>2
,p_column_alias=>'LAST_ACTIVITY'
,p_column_display_sequence=>2
,p_column_heading=>'Last Activity'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419344507144550643)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419332857720550610)
,p_plug_name=>'Most Active Pages'
,p_static_id=>'most-active-pages'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19419332923958550610)
,p_region_id=>wwv_flow_imp.id(19419332857720550610)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19419339683780550619)
,p_chart_id=>wwv_flow_imp.id(19419332923958550610)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select x.step_id||''. ''||(select page_name from apex_application_pages p where p.application_id = :app_id and page_id = x.step_id) label, ',
'        value',
'from ( select step_id,',
'              count(*) as value',
'         from apex_activity_log',
'        where flow_id = :app_id',
'          and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'          and step_id is not null',
'        group by step_id',
'        order by 2 desc',
'     ) x'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419340203319550620)
,p_chart_id=>wwv_flow_imp.id(19419332923958550610)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419340867763550621)
,p_chart_id=>wwv_flow_imp.id(19419332923958550610)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19419333240143550610)
,p_name=>'Recent Errors'
,p_static_id=>'recent-errors'
,p_template=>4075786578761660127
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sqlerrm    label,',
'       time_stamp value',
'  from apex_activity_log',
' where flow_id    = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'   and sqlerrm    is not null',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419342227355550631)
,p_query_column_id=>1
,p_column_alias=>'LABEL'
,p_column_display_sequence=>1
,p_column_heading=>'Label'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419342686135550633)
,p_query_column_id=>2
,p_column_alias=>'VALUE'
,p_column_display_sequence=>2
,p_column_heading=>'Value'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419333090789550610)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19419333120936550610)
,p_region_id=>wwv_flow_imp.id(19419333090789550610)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19419337244497550617)
,p_chart_id=>wwv_flow_imp.id(19419333120936550610)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') ) as label,',
'       count(*) as value',
'from apex_activity_log',
'where flow_id = :app_id',
'and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'group by nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') )',
'order by 2 desc'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261201145712Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145712Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419337761081550617)
,p_chart_id=>wwv_flow_imp.id(19419333120936550610)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19419338354815550618)
,p_chart_id=>wwv_flow_imp.id(19419333120936550610)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419346249811550648)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419332650369550610)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:RP,10011::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419347081752550649)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419333090789550610)
,p_button_name=>'VIEW_ACTIVITY_BY_USER2'
,p_static_id=>'view-activity-by-user2'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:RP,10011::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419346690140550649)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419332857720550610)
,p_button_name=>'VIEW_ACTIVITY_DETAILS'
,p_static_id=>'view-activity-details'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10014:&APP_SESSION.::&DEBUG.:RP,10014::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419347467589550649)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419333240143550610)
,p_button_name=>'VIEW_RECENT_ERRORS'
,p_static_id=>'view-recent-errors'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:RP,10012::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419333574246550610)
,p_name=>'P10010_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419333488033550610)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419333624769550610)
,p_name=>'Change Filters'
,p_static_id=>'change-filters'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10010_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419349041993550653)
,p_event_id=>wwv_flow_imp.id(19419333624769550610)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419332650369550610)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419349699690550654)
,p_event_id=>wwv_flow_imp.id(19419333624769550610)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419333090789550610)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419350140243550655)
,p_event_id=>wwv_flow_imp.id(19419333624769550610)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-3'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419332857720550610)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419350607284550656)
,p_event_id=>wwv_flow_imp.id(19419333624769550610)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-4'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419333240143550610)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419351172264550656)
,p_event_id=>wwv_flow_imp.id(19419333624769550610)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-5'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419333370398550610)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10011
begin
wwv_flow_imp_page.create_page(
 p_id=>10011
,p_name=>'Top Users'
,p_alias=>'TOP-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Top Users'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.hour-graph { display: table; width: 100%; }',
'span.hour { display: table-cell; padding: 0; font-size: 11px; text-align: center; min-width: 32px; }',
'span.hour-label { opacity: 0.5; }',
'span.hour-value { display: block; }',
'span.hour { background-color: var(--ut-palette-success); color:  var(--ut-palette-success-contrast); }',
'span.hour.is-null { background-color: var(--ut-component-highlight-background-color); color: var(--ut-component-text-default-color); }',
'span.hour.is-over1k { background-color: var(--ut-palette-primary); color:  var(--ut-palette-primary-contrast); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this report and chart to see the users with the most page views for the specified timeframe.</p>',
'<p>Select the reporting timeframe (Default = 1 day) and choose between the report and chart icons at the top of the page.</p>',
'<p>For the interactive report, use the search field, or select the <strong>User</strong> column heading, to select a specific user. You can perform numerous functions by clicking the <strong>Actions</strong> button, such as columns displayed / hidden'
||', rows per page, filter, and so forth. Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419384771182550774)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419384689105550774)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select the_user,',
'    ''<div class="hour-graph">''||',
'        ''<span class="hour''|| case when h00 = 0 then '' is-null'' when h00 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 0</span> <span class="hour-value">''|| ',
'        case when h00 > 999 then to_char((h00/1000),''99999999D0'') ||''k'' else to_char(h00) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h01 = 0 then '' is-null'' when h01 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 1</span> <span class="hour-value">''|| ',
'        case when h01 > 999 then to_char((h01/1000),''99999999D0'') ||''k'' else to_char(h01) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h02 = 0 then '' is-null'' when h02 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 2</span> <span class="hour-value">''|| ',
'        case when h02 > 999 then to_char((h02/1000),''99999999D0'') ||''k'' else to_char(h02) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h03 = 0 then '' is-null'' when h03 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 3</span> <span class="hour-value">''|| ',
'        case when h03 > 999 then to_char((h03/1000),''99999999D0'') ||''k'' else to_char(h03) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h04 = 0 then '' is-null'' when h04 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 4</span> <span class="hour-value">''|| ',
'        case when h04 > 999 then to_char((h04/1000),''99999999D0'') ||''k'' else to_char(h04) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h05 = 0 then '' is-null'' when h05 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 5</span> <span class="hour-value">''|| ',
'        case when h05 > 999 then to_char((h05/1000),''99999999D0'') ||''k'' else to_char(h05) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h06 = 0 then '' is-null'' when h06 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 6</span> <span class="hour-value">''|| ',
'        case when h06 > 999 then to_char((h06/1000),''99999999D0'') ||''k'' else to_char(h06) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h07 = 0 then '' is-null'' when h07 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 7</span> <span class="hour-value">''|| ',
'        case when h07 > 999 then to_char((h07/1000),''99999999D0'') ||''k'' else to_char(h07) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h08 = 0 then '' is-null'' when h08 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 8</span> <span class="hour-value">''|| ',
'        case when h08 > 999 then to_char((h08/1000),''99999999D0'') ||''k'' else to_char(h08) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h09 = 0 then '' is-null'' when h09 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 9</span> <span class="hour-value">''|| ',
'        case when h09 > 999 then to_char((h09/1000),''99999999D0'') ||''k'' else to_char(h09) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h10 = 0 then '' is-null'' when h10 > 999 then '' is-over1k'' end ||''"><span class="hour-label">10</span> <span class="hour-value">''|| ',
'        case when h10 > 999 then to_char((h10/1000),''99999999D0'') ||''k'' else to_char(h10) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h11 = 0 then '' is-null'' when h11 > 999 then '' is-over1k'' end ||''"><span class="hour-label">11</span> <span class="hour-value">''|| ',
'        case when h11 > 999 then to_char((h11/1000),''99999999D0'') ||''k'' else to_char(h11) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h12 = 0 then '' is-null'' when h12 > 999 then '' is-over1k'' end ||''"><span class="hour-label">12</span> <span class="hour-value">''|| ',
'        case when h12 > 999 then to_char((h12/1000),''99999999D0'') ||''k'' else to_char(h12) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h13 = 0 then '' is-null'' when h13 > 999 then '' is-over1k'' end ||''"><span class="hour-label">13</span> <span class="hour-value">''|| ',
'        case when h13 > 999 then to_char((h13/1000),''99999999D0'') ||''k'' else to_char(h13) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h14 = 0 then '' is-null'' when h14 > 999 then '' is-over1k'' end ||''"><span class="hour-label">14</span> <span class="hour-value">''|| ',
'        case when h14 > 999 then to_char((h14/1000),''99999999D0'') ||''k'' else to_char(h14) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h15 = 0 then '' is-null'' when h15 > 999 then '' is-over1k'' end ||''"><span class="hour-label">15</span> <span class="hour-value">''|| ',
'        case when h15 > 999 then to_char((h15/1000),''99999999D0'') ||''k'' else to_char(h15) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h16 = 0 then '' is-null'' when h16 > 999 then '' is-over1k'' end ||''"><span class="hour-label">16</span> <span class="hour-value">''|| ',
'        case when h16 > 999 then to_char((h16/1000),''99999999D0'') ||''k'' else to_char(h16) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h17 = 0 then '' is-null'' when h17 > 999 then '' is-over1k'' end ||''"><span class="hour-label">17</span> <span class="hour-value">''|| ',
'        case when h17 > 999 then to_char((h17/1000),''99999999D0'') ||''k'' else to_char(h17) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h18 = 0 then '' is-null'' when h18 > 999 then '' is-over1k'' end ||''"><span class="hour-label">18</span> <span class="hour-value">''|| ',
'        case when h18 > 999 then to_char((h18/1000),''99999999D0'') ||''k'' else to_char(h18) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h19 = 0 then '' is-null'' when h19 > 999 then '' is-over1k'' end ||''"><span class="hour-label">19</span> <span class="hour-value">''|| ',
'        case when h19 > 999 then to_char((h19/1000),''99999999D0'') ||''k'' else to_char(h19) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h20 = 0 then '' is-null'' when h20 > 999 then '' is-over1k'' end ||''"><span class="hour-label">20</span> <span class="hour-value">''|| ',
'        case when h20 > 999 then to_char((h20/1000),''99999999D0'') ||''k'' else to_char(h20) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h21 = 0 then '' is-null'' when h21 > 999 then '' is-over1k'' end ||''"><span class="hour-label">21</span> <span class="hour-value">''|| ',
'        case when h21 > 999 then to_char((h21/1000),''99999999D0'') ||''k'' else to_char(h21) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h22 = 0 then '' is-null'' when h22 > 999 then '' is-over1k'' end ||''"><span class="hour-label">22</span> <span class="hour-value">''|| ',
'        case when h22 > 999 then to_char((h22/1000),''99999999D0'') ||''k'' else to_char(h22) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h23 = 0 then '' is-null'' when h23 > 999 then '' is-over1k'' end ||''"><span class="hour-label">23</span> <span class="hour-value">''|| ',
'        case when h23 > 999 then to_char((h23/1000),''99999999D0'') ||''k'' else to_char(h23) end ||''</span></span>''||',
'        ''</div>'' hours,',
'        page_events,',
'    median_elapsed,',
'    rows_fetched,',
'    ir_searches,',
'    errors,',
'    most_recent',
'    from (  ',
'    select userid_lc                    as the_user,',
'        count(*)                        as page_events,',
'        median(elap)                    as median_elapsed,',
'        sum(num_rows)                   as rows_fetched,',
'        sum(decode(ir_search,null,0,1)) as ir_searches,',
'        sum(decode(sqlerrm,null,0,1))   as errors,',
'        max(time_stamp)                 as most_recent,',
'        sum(decode(to_char(time_stamp,''HH24''),0,1,0)) h00,',
'        sum(decode(to_char(time_stamp,''HH24''),1,1,0)) h01,',
'        sum(decode(to_char(time_stamp,''HH24''),2,1,0)) h02,',
'        sum(decode(to_char(time_stamp,''HH24''),3,1,0)) h03,',
'        sum(decode(to_char(time_stamp,''HH24''),4,1,0)) h04,',
'        sum(decode(to_char(time_stamp,''HH24''),5,1,0)) h05,',
'        sum(decode(to_char(time_stamp,''HH24''),6,1,0)) h06,',
'        sum(decode(to_char(time_stamp,''HH24''),7,1,0)) h07,',
'        sum(decode(to_char(time_stamp,''HH24''),8,1,0)) h08,',
'        sum(decode(to_char(time_stamp,''HH24''),9,1,0)) h09,',
'        sum(decode(to_char(time_stamp,''HH24''),10,1,0)) h10,',
'        sum(decode(to_char(time_stamp,''HH24''),11,1,0)) h11,',
'        sum(decode(to_char(time_stamp,''HH24''),12,1,0)) h12,',
'        sum(decode(to_char(time_stamp,''HH24''),13,1,0)) h13,',
'        sum(decode(to_char(time_stamp,''HH24''),14,1,0)) h14,',
'        sum(decode(to_char(time_stamp,''HH24''),15,1,0)) h15,',
'        sum(decode(to_char(time_stamp,''HH24''),16,1,0)) h16,',
'        sum(decode(to_char(time_stamp,''HH24''),17,1,0)) h17,',
'        sum(decode(to_char(time_stamp,''HH24''),18,1,0)) h18,',
'        sum(decode(to_char(time_stamp,''HH24''),19,1,0)) h19,',
'        sum(decode(to_char(time_stamp,''HH24''),20,1,0)) h20,',
'        sum(decode(to_char(time_stamp,''HH24''),21,1,0)) h21,',
'        sum(decode(to_char(time_stamp,''HH24''),22,1,0)) h22,',
'        sum(decode(to_char(time_stamp,''HH24''),23,1,0)) h23',
'    from apex_activity_log l',
'    where flow_id = :APP_ID',
'        and time_stamp >= sysdate - ( 1/24/60/60 * :P10011_TIMEFRAME )',
'        and userid is not null',
'    group by userid_lc) x'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419385787822550774)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419385787822550774
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419389466594550804)
,p_db_column_name=>'ERRORS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419387449412550792)
,p_db_column_name=>'HOURS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Activity by Hour'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419389043512550801)
,p_db_column_name=>'IR_SEARCHES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'IR Search'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419388271117550797)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419389840575550807)
,p_db_column_name=>'MOST_RECENT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Most_Recent'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419387892567550795)
,p_db_column_name=>'PAGE_EVENTS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Page Events'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419388609292550799)
,p_db_column_name=>'ROWS_FETCHED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Rows Fetched'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419387030245550790)
,p_db_column_name=>'THE_USER'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419392819209550819)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'THE_USER:HOURS:PAGE_EVENTS'
,p_sort_column_1=>'PAGE_EVENTS'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'MOST_RECENT'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419384920938550774)
,p_plug_name=>'Top Users Chart'
,p_static_id=>'top-users-chart'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10011_VIEW_AS'
,p_plug_display_when_cond2=>'CHART'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19419385059923550774)
,p_region_id=>wwv_flow_imp.id(19419384920938550774)
,p_chart_type=>'donut'
,p_height=>'600'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>.02
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){ ',
'',
'    this.pieSliceLabel = function(dataContext) {',
'        var series_name,',
'            percent = Math.round(dataContext.value/dataContext.totalValue*100);',
'        ',
'        if ( dataContext.seriesData ) {',
'            series_name = dataContext.seriesData.name;',
'        } else {',
'            series_name = ''Other'';',
'        }',
'        return series_name + " " + percent + "% ( " + dataContext.value + " )";',
'    }',
'    ',
'    // Set chart initialization options ',
'    options.dataLabel = pieSliceLabel; ',
'    return options; ',
'}'))
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19419395815517550824)
,p_chart_id=>wwv_flow_imp.id(19419385059923550774)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc as userid,',
'       count(*) as page_views',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10011_TIMEFRAME )',
'   and userid     is not null',
' group by userid_lc',
' order by 2'))
,p_ajax_items_to_submit=>'P10011_TIMEFRAME'
,p_series_type=>'donut'
,p_items_value_column_name=>'PAGE_VIEWS'
,p_items_label_column_name=>'USERID'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419385368940550774)
,p_name=>'P10011_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419384771182550774)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419385108233550774)
,p_name=>'P10011_VIEW_AS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19419384771182550774)
,p_prompt=>'View As'
,p_source=>'REPORT'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'VIEW_AS_REPORT_CHART'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '2',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419384816281550774)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10011_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419394425867550823)
,p_event_id=>wwv_flow_imp.id(19419384816281550774)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419384689105550774)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419397878267550827)
,p_event_id=>wwv_flow_imp.id(19419384816281550774)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419384689105550774)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10012
begin
wwv_flow_imp_page.create_page(
 p_id=>10012
,p_name=>'Application Error Log'
,p_alias=>'APPLICATION-ERROR-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Error Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of all unexpected errors logged by this application.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back t'
||'o the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419377423159550757)
,p_plug_name=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id,',
'       userid,',
'       time_stamp err_time,',
'       sqlerrm,',
'       sqlerrm_component_type,',
'       sqlerrm_component_name',
'  from apex_activity_log',
' where flow_id = :app_id',
'   and sqlerrm is not null'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419378007042550757)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419378007042550757
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419380212292550765)
,p_db_column_name=>'ERR_TIME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Err Time'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419380626869550767)
,p_db_column_name=>'SQLERRM'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419381463134550769)
,p_db_column_name=>'SQLERRM_COMPONENT_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419381095058550768)
,p_db_column_name=>'SQLERRM_COMPONENT_TYPE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Context'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419379445488550762)
,p_db_column_name=>'STEP_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419379825435550764)
,p_db_column_name=>'USERID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419383910488550773)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STEP_ID:USERID:ERR_TIME:SQLERRM:SQLERRM_COMPONENT_TYPE:SQLERRM_COMPONENT_NAME:'
,p_sort_column_1=>'ERROR_TIME'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10013
begin
wwv_flow_imp_page.create_page(
 p_id=>10013
,p_name=>'Page Performance'
,p_alias=>'PAGE-PERFORMANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Performance'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the page performance and popularity. The report is ordered by <strong>Weighted Performance</strong> which is calculated by multiplying the Median Elapsed time and number of Page Views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419363272616550705)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419363109687550705)
,p_plug_name=>'Page Performance'
,p_static_id=>'page-performance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id page,',
'    (   select page_name',
'        from apex_application_pages p',
'        where p.page_id = l.step_id',
'            and p.application_id = :app_id ) page_name,',
'    median(elap)                   median_elapsed,',
'    count(*) * median(elap)        weighted_performance,',
'    sum(decode(sqlerrm,null,0,1))  errors,',
'    count(distinct userid)         distinct_users,',
'    count(distinct session_id)     application_sessions,',
'    count(*)                       page_views,',
'    max(elap)                      max_elapsed,',
'    sum(nvl(num_rows,0))           total_rows,',
'    sum(decode(page_mode,''P'',1,0)) partial_page_views,',
'    sum(decode(page_mode,''D'',1,0)) full_page_views,',
'    min(elap)                      min_elapsed,',
'    avg(elap)                      avg_elapsed',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10013_TIMEFRAME )',
'    and userid is not null',
'group by step_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419363730747550705)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419363730747550705
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419367584532550738)
,p_db_column_name=>'APPLICATION_SESSIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Application Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419370375606550749)
,p_db_column_name=>'AVG_ELAPSED'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Avg Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419367149991550737)
,p_db_column_name=>'DISTINCT_USERS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Distinct Users'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419366750220550736)
,p_db_column_name=>'ERRORS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419369536715550746)
,p_db_column_name=>'FULL_PAGE_VIEWS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Full Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419368394516550742)
,p_db_column_name=>'MAX_ELAPSED'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Max Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419365935679550733)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419369928853550747)
,p_db_column_name=>'MIN_ELAPSED'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Min Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419365169601550729)
,p_db_column_name=>'PAGE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419365584541550731)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419367981238550740)
,p_db_column_name=>'PAGE_VIEWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419369136730550744)
,p_db_column_name=>'PARTIAL_PAGE_VIEWS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Partial Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419368726030550743)
,p_db_column_name=>'TOTAL_ROWS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419366331197550734)
,p_db_column_name=>'WEIGHTED_PERFORMANCE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Weighted Performance'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D99'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419375283759550755)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE:PAGE_NAME:MEDIAN_ELAPSED:WEIGHTED_PERFORMANCE:ERRORS:DISTINCT_USERS:APPLICATION_SESSIONS:PAGE_VIEWS'
,p_sort_column_1=>'WEIGHTED_PERFORMANCE'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'PAGE_VIEWS'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419363041440550705)
,p_name=>'P10013_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419363272616550705)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419363337920550705)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10013_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419376875840550757)
,p_event_id=>wwv_flow_imp.id(19419363337920550705)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419363109687550705)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145714Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145714Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10014
begin
wwv_flow_imp_page.create_page(
 p_id=>10014
,p_name=>'Page Views'
,p_alias=>'PAGE-VIEWS'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Views'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the most recent page views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419351888231550657)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419351704466550657)
,p_plug_name=>'Page Views'
,p_static_id=>'page-views'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    step_id||''. ''||(select page_name',
'                    from apex_application_pages p',
'                    where p.page_id = l.step_id',
'                        and p.application_id = :APP_ID) page_name,',
'    userid_lc     user_id,',
'    time_stamp    timestamp,',
'    elap          elapsed,',
'    step_id       page,',
'    decode(page_mode,''P'',''Partial'',''D'',''Full'',page_mode) page_mode,',
'    component_name,',
'    num_rows,',
'    ir_search,',
'    sqlerrm  error',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10014_TIMEFRAME )',
'    and userid is not null',
'    and step_id is not null',
'order by time_stamp desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419352397473550657)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419352397473550657
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419356044365550691)
,p_db_column_name=>'COMPONENT_NAME'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419354824391550687)
,p_db_column_name=>'ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419357279012550696)
,p_db_column_name=>'ERROR'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419356861221550694)
,p_db_column_name=>'IR_SEARCH'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'IR Search'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419356405271550693)
,p_db_column_name=>'NUM_ROWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Num Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419355277796550688)
,p_db_column_name=>'PAGE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419355634891550690)
,p_db_column_name=>'PAGE_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419353667986550682)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419354467187550686)
,p_db_column_name=>'TIMESTAMP'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Timestamp'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419354041150550684)
,p_db_column_name=>'USER_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419360917427550702)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:USER_ID:TIMESTAMP:ELAPSED:PAGE_MODE'
,p_sort_column_1=>'TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419351689942550657)
,p_name=>'P10014_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419351888231550657)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419351978109550657)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10014_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419362538733550704)
,p_event_id=>wwv_flow_imp.id(19419351978109550657)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419351704466550657)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145713Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145713Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10015
begin
wwv_flow_imp_page.create_page(
 p_id=>10015
,p_name=>'Automations Log'
,p_alias=>'AUTOMATIONS-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Automations Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the automations log.</p>',
'<p>Review logged information about previous automation executions. The log contains start and end timestamps as well as details about processed rows (successful and with errors). Drill down into Messages to see individual messages for processed rows.'
||'</p>',
''))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419398433083550828)
,p_plug_name=>'Automations Log'
,p_static_id=>'automations-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.id,',
'       l.start_timestamp,',
'       a.name automation_name,',
'       l.status,',
'       l.successful_row_count,',
'       l.error_row_count,',
'       (select count(1) from apex_automation_msg_log m where m.automation_log_id = l.id) msg_count,',
'       l.is_job,',
'       l.end_timestamp',
'  from apex_appl_automations a, apex_automation_log l',
' where a.automation_id = l.automation_id',
' and l.application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419399093600550828)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>19419399093600550828
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419401189088550843)
,p_db_column_name=>'AUTOMATION_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Automation'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419403681224550859)
,p_db_column_name=>'END_TIMESTAMP'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ended'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419402384583550851)
,p_db_column_name=>'ERROR_ROW_COUNT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Error Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419400322771550837)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419403282102550857)
,p_db_column_name=>'IS_JOB'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Scheduled'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419402756216550854)
,p_db_column_name=>'MSG_COUNT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Message'
,p_column_link=>'f?p=&APP_ID.:10016:&APP_SESSION.::&DEBUG.:RP,10016:P10016_LOG_ID:#ID#'
,p_column_linktext=>'#MSG_COUNT#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419400705599550841)
,p_db_column_name=>'START_TIMESTAMP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Started'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419401543923550846)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419401987966550849)
,p_db_column_name=>'SUCCESSFUL_ROW_COUNT'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Successful Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419407066475550863)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'START_TIMESTAMP:AUTOMATION_NAME:STATUS:SUCCESSFUL_ROW_COUNT:ERROR_ROW_COUNT:MSG_COUNT'
,p_sort_column_1=>'START_TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10016
begin
wwv_flow_imp_page.create_page(
 p_id=>10016
,p_name=>'Log Messages'
,p_alias=>'LOG-MESSAGES'
,p_page_mode=>'MODAL'
,p_step_title=>'Log Messages'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418607049192545985)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419408027306550864)
,p_plug_name=>'Automation Execution'
,p_static_id=>'automation-execution'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19419410483974550868)
,p_name=>'Messages'
,p_static_id=>'messages'
,p_template=>2103954283454391425
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select message_timestamp,',
'       message,',
'       message_type,',
'       pk_value',
'  from apex_automation_msg_log',
' where automation_log_id = :P10016_LOG_ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>50
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419411538941550884)
,p_query_column_id=>2
,p_column_alias=>'MESSAGE'
,p_column_display_sequence=>2
,p_column_heading=>'Message'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419411150172550882)
,p_query_column_id=>1
,p_column_alias=>'MESSAGE_TIMESTAMP'
,p_column_display_sequence=>1
,p_column_heading=>'Timestamp'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_default_sort_dir=>'desc'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419411953330550885)
,p_query_column_id=>3
,p_column_alias=>'MESSAGE_TYPE'
,p_column_display_sequence=>3
,p_column_heading=>'Message Type'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419412376985550886)
,p_query_column_id=>4
,p_column_alias=>'PK_VALUE'
,p_column_display_sequence=>4
,p_column_heading=>'Primary Key Value'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419408855454550866)
,p_name=>'P10016_AUTOMATION_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19419408027306550864)
,p_prompt=>'Automation'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419408491196550865)
,p_name=>'P10016_LOG_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419408027306550864)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419409213980550866)
,p_name=>'P10016_START_TIMESTAMP'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19419408027306550864)
,p_prompt=>'Started'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419409654938550867)
,p_name=>'P10016_STATUS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19419408027306550864)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419410050553550867)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Log Detail'
,p_static_id=>'get-log-detail'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select automation_name,',
'       start_timestamp,',
'       status',
'  into :P10016_AUTOMATION_NAME,',
'       :P10016_START_TIMESTAMP,',
'       :P10016_STATUS',
'  from apex_automation_log',
' where id = :P10016_LOG_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>19419410050553550867
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'Configure Access Control'
,p_alias=>'CONFIGURE-ACCESS-CONTROL'
,p_page_mode=>'MODAL'
,p_step_title=>'Configure Access Control'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'U'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the appropriate choice for any authenticated users.<br> ',
'Selecting <strong>No</strong> makes the application more secure as only specified users can access the application. ',
'However, if your application has a large user community then maintaining users may be onerous, and you may prefer to choose <strong>Yes</strong> and only enter application Administrators, and possibly Contributors.<br>',
'If you select <strong>Yes</strong> then you must also select how users not included in the users list are treated.</p>',
'<p>Select between requiring email addresses and any alphanumeric value for Usernames.<br>',
'Generally, you should set this setting to <strong>E-mail Address</strong> if your application uses (or will be configured to use) a centralized authentication scheme such as Oracle Access Manager, or SSO.</p>',
'<p><em><strong>Note:</strong> This application supports the following 3 access levels: Reader, Contributor, and Administrator.',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'</em></p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419414231482550890)
,p_plug_name=>'Access Control Configuration'
,p_static_id=>'access-control-configuration'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419414367118550890)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419415423505550892)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19419414367118550890)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419415875750550892)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419414367118550890)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19419416372742550893)
,p_button_id=>wwv_flow_imp.id(19419415875750550892)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(19419416968986550893)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419417234551550894)
,p_name=>'P10020_ALLOW_OTHER_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19419414231482550890)
,p_prompt=>'Any authenticated user may access this application'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' ) = ''ACL_ONLY'' then',
'    return ''N'';',
'else',
'    return ''Y'';',
'end if;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_YES_NO'
,p_grid_label_column_span=>3
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'Choose <strong>No</strong> if all users are defined in the access control list. Choose <strong>Yes</strong> if authenticated users not in the access control list may also use this application.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419417625594550894)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Access Control'
,p_static_id=>'set-access-control'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    if :P10020_ALLOW_OTHER_USERS = ''Y'' then',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ALL_USERS'');',
'    else',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ACL_ONLY'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Access Control settings saved.'
,p_internal_uid=>19419417625594550894
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10021
begin
wwv_flow_imp_page.create_page(
 p_id=>10021
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page shows a report of the application users and the access level granted.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features.<br>',
'Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>',
'<p>Click the edit icon (yellow pencil) to edit the user details and access level, or to delete the user.</p>',
'<p>Click <strong>Add User</strong>, at the top of the report, to add a new user and their access level.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419418091556550895)
,p_plug_name=>'Manage User Access'
,p_static_id=>'manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'   user_name_lc USERNAME,',
'   role_names ACCESS_ROLE',
'from APEX_APPL_ACL_USERS',
'where APPLICATION_ID = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(19419418885435550895)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:RP:P10022_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>19419418885435550895
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419420997071550906)
,p_db_column_name=>'ACCESS_ROLE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Roles'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419420138356550901)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(19419420501261550904)
,p_db_column_name=>'USERNAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(19419422534302550909)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'USERNAME:ACCESS_ROLE'
,p_sort_column_2=>'USERNAME'
,p_sort_direction_2=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419423218811550910)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19419418091556550895)
,p_button_name=>'ADD_MULTIPLE_USERS'
,p_static_id=>'add-multiple-users'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Add Multiple Users'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10023:&APP_SESSION.::&DEBUG.:10023::'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419423692002550910)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19419418091556550895)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:10022::'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19419418157776550895)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(19419418091556550895)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19419424341189550911)
,p_event_id=>wwv_flow_imp.id(19419418157776550895)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19419418091556550895)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10022
begin
wwv_flow_imp_page.create_page(
 p_id=>10022
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS1'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this form to enter users, their email address and set their access level. ',
'The settings defined under <em>Configure Access Control</em> will determine whether the username must be their email address or can be any alphanumeric entry.</p>',
'<p>This application supports the following 3 access levels: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'<p>When editing an existing user you can lock their account which will prevent them from accessing the application.</p>',
'<p><em><strong>Note:</strong>   If using Oracle APEX accounts then users entered here must also be defined as end users by a Workspace Administrator, who can also set their password.</em></p>'))
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419424923259550912)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419424885299550912)
,p_plug_name=>'Form on Manage User Access'
,p_static_id=>'form-on-manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_APPL_ACL_USERS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419425946324550913)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419424923259550912)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19419426477676550914)
,p_button_id=>wwv_flow_imp.id(19419425946324550913)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419427763341550915)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19419424923259550912)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'NEXT'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419426987513550914)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19419424923259550912)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419427328089550915)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19419424923259550912)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419428501527550916)
,p_name=>'P10022_APPLICATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_item_source_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_item_default=>'&APP_ID.'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419428127579550915)
,p_name=>'P10022_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_item_source_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145715Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145715Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419429252457550918)
,p_name=>'P10022_ROLE_IDS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_item_source_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_prompt=>'Roles'
,p_source=>'ROLE_IDS'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>When Access Control is enabled, Administrators have the ability to restrict access to certain application features for authenticated users. This application supports the following 3 roles: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create,edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>,in addition to Contributors capability,can also perform configuration of the application.</li>',
'</ul>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419428925157550917)
,p_name=>'P10022_USER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_item_source_plug_id=>wwv_flow_imp.id(19419424885299550912)
,p_prompt=>'Username'
,p_source=>'USER_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>255
,p_read_only_when=>'P10022_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19419430473644550921)
,p_validation_name=>'Cannot remove yourself from administrator'
,p_static_id=>'cannot-remove-yourself-from-administrator'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10022_USER_NAME = :APP_USER and',
'    apex_acl.is_role_removed_from_user (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :APP_USER,',
'        p_role_static_id => ''ADMINISTRATOR'',',
'        p_role_ids       => apex_string.split_numbers(',
'                                p_str => case when :REQUEST = ''DELETE'' then',
'                                             null',
'                                         else',
'                                             :P10022_ROLE_IDS',
'                                         end,',
'                                p_sep => '':'') ) then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'You cannot remove administrator role from yourself.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419431605401550922)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19419431605401550922
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419430811763550921)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_region_id=>wwv_flow_imp.id(19419424885299550912)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Manage User Access'
,p_static_id=>'initialize-form-manage-user-access'
,p_internal_uid=>19419430811763550921
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419431233324550922)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(19419424885299550912)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Manage User Access'
,p_static_id=>'process-form-manage-user-access'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19419431233324550922
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10023
begin
wwv_flow_imp_page.create_page(
 p_id=>10023
,p_name=>'Add Multiple Users - Step 1'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-1'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432053414550923)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432190379550923)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419434292028550925)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419432053414550923)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19419434725152550926)
,p_button_id=>wwv_flow_imp.id(19419434292028550925)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419432265774550923)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419432053414550923)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>2086257187394300437
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(19419435299816550926)
,p_branch_action=>'f?p=&APP_ID.:10024:&APP_SESSION.::&DEBUG.:RP,10024::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(19419432265774550923)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419436093417550927)
,p_name=>'P10023_PRELIM_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19419432190379550923)
,p_prompt=>'Usernames'
,p_placeholder=>'Enter usernames here'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>80
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_inline_help_text=>'Enter usernames separated by commas, semicolons, or whitespace. Existing or duplicate usernames will automatically be ignored.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419435620450550926)
,p_name=>'P10023_ROLE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19419432190379550923)
,p_prompt=>'Roles'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419436472865550928)
,p_name=>'P10023_USERNAME_FORMAT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(19419432190379550923)
,p_prompt=>'Username Format'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'EMAIL_USERNAME_FORMAT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419437554404550930)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Collections'
,p_static_id=>'create-collections'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_line      varchar2(32767);',
'    l_emails    apex_t_varchar2;',
'    l_username  varchar2(4000);',
'    l_at        number;',
'    l_dot       number;',
'    l_valid     boolean := true;',
'    l_domain    varchar2(4000);',
'begin',
'    -- create collections',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_VALID'');',
'',
'    -- replace delimiting characters with commas',
'    l_line := :P10023_PRELIM_USERS;',
'    l_line := replace(l_line, chr(10), '' '');',
'    l_line := replace(l_line, chr(13), '' '');',
'    l_line := replace(l_line, chr(9),  '' '');',
'    l_line := replace(l_line, ''<'', '' '');',
'    l_line := replace(l_line, ''>'', '' '');',
'    l_line := replace(l_line, '';'', '' '');',
'    l_line := replace(l_line, '':'', '' '');',
'    l_line := replace(l_line, ''('', '' '');',
'    l_line := replace(l_line, '')'', '' '');',
'    l_line := replace(l_line, '' '', '','');',
'',
'    -- get one comma separated line of emails',
'    for j in 1 .. 1000 loop',
'        if instr(l_line, '',,'') > 0 then',
'            l_line := replace(l_line, '',,'', '','');',
'        else',
'            exit;',
'        end if;',
'    end loop;',
'',
'    -- get an array of emails',
'    l_emails := apex_string.split(l_line, '','');',
'',
'    -- add emails to a collection',
'    l_username := null;',
'    l_domain   := null;',
'    l_at       := 0;',
'    l_dot      := 0;',
'    for j in 1..l_emails.count loop',
'        l_valid    := true;',
'        l_username := upper(trim(l_emails(j)));',
'        l_username := trim(both ''.'' from l_username);',
'        l_username := replace(l_username, '' '', null);',
'        l_username := replace(l_username, chr(10), null);',
'        l_username := replace(l_username, chr(9), null);',
'        l_username := replace(l_username, chr(13), null);',
'        l_username := replace(l_username, chr(49824), null);',
'',
'        if l_username is not null then',
'            if nvl(:P10023_USERNAME_FORMAT,''x'') = ''EMAIL'' then',
'              -- Validate',
'              l_at     := instr(nvl(l_username, ''x''), ''@'');',
'              l_domain := substr(l_username, l_at+1);',
'              l_dot    := instr(l_domain, ''.'');',
'              if l_at < 2 then',
'                  -- invalid email',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_AT_SIGN''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'',
'              if l_dot = 0 and l_valid then',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_DOT''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'            end if;',
'',
'            if l_valid and length(l_username) > 255 then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.USERNAME_TOO_LONG''));',
'                commit;',
'                l_valid := false;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select user_name username',
'                             from APEX_APPL_ACL_USERS',
'                            where user_name = l_username and application_id = :APP_ID)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.ALREADY_IN_ACL''));',
'                    commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select c001',
'                             from apex_collections',
'                            where collection_name = ''ACL_BULK_USER_VALID''',
'                              and c001            = l_username)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.DUPLICATE_USER''));',
'                        commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_VALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => null,',
'                    p_c003            => :P10023_ROLE);',
'                    commit;',
'            end if;',
'',
'        end if;',
'        l_username := null;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19419432265774550923)
,p_internal_uid=>19419437554404550930
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/pages/page_10024
begin
wwv_flow_imp_page.create_page(
 p_id=>10024
,p_name=>'Add Multiple Users - Step 2'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-2'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(19418610202607545991)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-ListView-item .fa {',
'  color: var(--ut-component-text-muted-color);',
'}',
'',
'.a-ListView-item .u-success-text {',
'  color: var(--ut-palette-success) !important;',
'}'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(19418608802516545988)
,p_required_patch=>wwv_flow_imp.id(19418606904226545985)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_last_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432343384550923)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19419432621159550923)
,p_name=>'Exceptions'
,p_static_id=>'exceptions'
,p_parent_plug_id=>wwv_flow_imp.id(19419432470982550923)
,p_template=>2667762537863948531
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-collapsed:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select c001 username, c002 reason',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID''',
'order by 1'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID'''))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419439845180550937)
,p_query_column_id=>2
,p_column_alias=>'REASON'
,p_column_display_sequence=>2
,p_column_heading=>'Reason'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19419439408495550936)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432862694550923)
,p_plug_name=>'Hidden Items'
,p_static_id=>'hidden-items'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419442756639550942)
,p_plug_name=>'No Valid Users Exist - Page Info'
,p_static_id=>'no-valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'<p>No valid new users found</p>'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432720092550923)
,p_plug_name=>'&P10024_VALID_COUNT. Users to Add'
,p_static_id=>'p10024-valid-count-users-to-add'
,p_parent_plug_id=>wwv_flow_imp.id(19419432470982550923)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c001 username',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID''',
'order by 1'))
,p_plug_source_type=>'NATIVE_JQM_LIST_VIEW'
,p_plug_query_num_rows=>10000
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'list_view_features', 'ADVANCED_FORMATTING',
  'text_formatting', '&USERNAME!HTML.')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419442042094550941)
,p_plug_name=>'Valid Users Exist - Page Info'
,p_static_id=>'valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return ''<p>'' ||',
'       apex_lang.message (',
'           ''APEX.FEATURE.ACL.BULK_USER.CREATE_CONFIRM'',',
'           apex_escape.html(:P10024_VALID_COUNT),',
'           apex_escape.html(:P10024_ROLE)',
'       ) ||',
'       ''</p>'';'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19419432470982550923)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419443805042550944)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419432343384550923)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(19419444354315550944)
,p_button_id=>wwv_flow_imp.id(19419443805042550944)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419443447410550943)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(19419432343384550923)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'javascript:history.back();'
,p_icon_css_classes=>'fa-chevron-left'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19419432947088550923)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(19419432343384550923)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Users'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_button_condition_type=>'EXISTS'
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419445670082550946)
,p_name=>'P10024_INVALID_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19419432862694550923)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419444838972550945)
,p_name=>'P10024_ROLE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19419432862694550923)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select LISTAGG( role_name, '', '')',
'         WITHIN GROUP (ORDER BY role_name) role_name',
'from APEX_APPL_ACL_ROLES',
'where application_id = :APP_ID',
'and instr(:P10023_ROLE, role_id, 1) > 0'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19419445216975550945)
,p_name=>'P10024_VALID_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19419432862694550923)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419446090842550947)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Users to Access Control List'
,p_static_id=>'add-users-to-access-control-list'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_user_role_ids apex_application_global.vc_arr2;',
'begin',
'    for c in (  select distinct c001 as username, c003 as user_roles',
'                from   apex_collections',
'                where  collection_name = ''ACL_BULK_USER_VALID'' )',
'    loop',
'         l_user_role_ids := apex_util.string_to_table(c.user_roles);',
'         for i in 1..l_user_role_ids.count loop',
'             apex_acl.add_user_role(p_application_id => :APP_ID, p_user_name => c.username, p_role_id => l_user_role_ids(i));',
'         end loop;',
'    end loop;',
'',
'    apex_collection.delete_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.delete_collection(''ACL_BULK_USER_VALID'');',
'    :P10023_PRELIM_USERS := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19419432947088550923)
,p_process_success_message=>'User(s) added.'
,p_internal_uid=>19419446090842550947
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19419446458778550948)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19419446458778550948
,p_created_on=>wwv_flow_imp.dz('20261201145716Z')
,p_updated_on=>wwv_flow_imp.dz('20261201145716Z')
,p_created_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
,p_updated_by=>'PAGADALAMANIKANTA35@GMAIL.COM'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
