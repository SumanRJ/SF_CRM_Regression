import random
import string
from time import sleep

from robot.libraries.BuiltIn import BuiltIn
# from selenium import webdriver

__version__ = '1.0.0'

import webdrivermanager
from selenium.webdriver.common.by import By
from selenium.webdriver.support.select import Select

class CustomLib(object):
    ROBOT_LIBRARY_VERSION = __version__
    ROBOT_LIBRARY_SCOPE = 'GLOBAL'
    
    def get_wd_element(self, element):
        try:
            wd = BuiltIn().get_library_instance('SeleniumLibrary').driver
            if element.startswith("id:"):
                wd_element = wd.find_element(By.ID, value=element.split("id:")[1])
            elif element.startswith("name:"):
                wd_element = wd.find_element(By.ID, value=element.split("name:")[1])
            elif element.startswith("identifier:"):
                wd_element = wd.find_element(By.ID, value=element.split("identifier:")[1])
            elif element.startswith("class:"):
                wd_element = wd.find_element(By.CLASS_NAME, value=element.split("class:")[1])
            elif element.startswith("tag:"):
                wd_element = wd.find_element(By.TAG_NAME, value=element.split("tag:")[1])
            elif element.startswith("xpath:"):
                wd_element = wd.find_element(By.XPATH, value=element.split("xpath:")[1])
            elif element.startswith("css:"):
                wd_element = wd.find_element(By.CSS_SELECTOR, value=element.split("css:")[1])
            elif element.startswith("link:"):
                wd_element = wd.find_element(By.LINK_TEXT, value=element.split("link:")[1])
            elif element.startswith("partial link:"):
                wd_element = wd.find_element(By.PARTIAL_LINK_TEXT, value=element.split("partial link:")[1])
            elif element.startswith("id="):
                wd_element = wd.find_element(By.ID, value=element.split("id=")[1])
            elif element.startswith("name="):
                wd_element = wd.find_element(By.ID, value=element.split("name=")[1])
            elif element.startswith("identifier="):
                wd_element = wd.find_element(By.ID, value=element.split("identifier=")[1])
            elif element.startswith("class="):
                wd_element = wd.find_element(By.CLASS_NAME, value=element.split("class=")[1])
            elif element.startswith("tag="):
                wd_element = wd.find_element(By.TAG_NAME, value=element.split("tag=")[1])
            elif element.startswith("xpath="):
                wd_element = wd.find_element(By.XPATH, value=element.split("xpath=")[1])
            elif element.startswith("css="):
                wd_element = wd.find_element(By.CSS_SELECTOR, value=element.split("css=")[1])
            elif element.startswith("link="):
                wd_element = wd.find_element(By.LINK_TEXT, value=element.split("link=")[1])
            elif element.startswith("partial link="):
                wd_element = wd.find_element(By.PARTIAL_LINK_TEXT, value=element.split("partial link=")[1])
            elif element.startswith("//"):
                wd_element = wd.find_element(By.XPATH, value=element)
            elif element.startswith("(//"):
                wd_element = wd.find_element(By.XPATH, value=element)
            else:
                wd_element = wd.find_element(By.ID, value=element)
            return wd_element
        except Exception as e:
            print('get_wd_element failed. Element: "' + element + '". Error: ' + str(e))
            BuiltIn().fail("get_wd_element failed")

    def get_wd_elements(self, element):
        try:
            wd = BuiltIn().get_library_instance('SeleniumLibrary').driver
            if element.startswith("id:"):
                wd_elements = wd.find_elements(By.ID, value=element.split("id:")[1])
            elif element.startswith("name:"):
                wd_elements = wd.find_elements(By.ID, value=element.split("name:")[1])
            elif element.startswith("identifier:"):
                wd_elements = wd.find_elements(By.ID, value=element.split("identifier:")[1])
            elif element.startswith("class:"):
                wd_elements = wd.find_elements(By.CLASS_NAME, value=element.split("class:")[1])
            elif element.startswith("tag:"):
                wd_elements = wd.find_elements(By.TAG_NAME, value=element.split("tag:")[1])
            elif element.startswith("xpath:"):
                wd_elements = wd.find_elements(By.XPATH, value=element.split("xpath:")[1])
            elif element.startswith("css:"):
                wd_elements = wd.find_elements(By.CSS_SELECTOR, value=element.split("css:")[1])
            elif element.startswith("link:"):
                wd_elements = wd.find_elements(By.LINK_TEXT, value=element.split("link:")[1])
            elif element.startswith("partial link:"):
                wd_elements = wd.find_elements(By.PARTIAL_LINK_TEXT, value=element.split("partial link:")[1])
            elif element.startswith("id="):
                wd_elements = wd.find_elements(By.ID, value=element.split("id=")[1])
            elif element.startswith("name="):
                wd_elements = wd.find_elements(By.ID, value=element.split("name=")[1])
            elif element.startswith("identifier="):
                wd_elements = wd.find_elements(By.ID, value=element.split("identifier=")[1])
            elif element.startswith("class="):
                wd_elements = wd.find_elements(By.CLASS_NAME, value=element.split("class=")[1])
            elif element.startswith("tag="):
                wd_elements = wd.find_elements(By.TAG_NAME, value=element.split("tag=")[1])
            elif element.startswith("xpath="):
                wd_elements = wd.find_elements(By.XPATH, value=element.split("xpath=")[1])
            elif element.startswith("css="):
                wd_elements = wd.find_elements(By.CSS_SELECTOR, value=element.split("css=")[1])
            elif element.startswith("link="):
                wd_elements = wd.find_elements(By.LINK_TEXT, value=element.split("link=")[1])
            elif element.startswith("partial link="):
                wd_elements = wd.find_elements(By.PARTIAL_LINK_TEXT, value=element.split("partial link=")[1])
            elif element.startswith("//"):
                wd_elements = wd.find_elements(By.XPATH, value=element)
            elif element.startswith("(//"):
                wd_elements = wd.find_elements(By.XPATH, value=element)
            else:
                wd_elements = wd.find_elements(By.ID, value=element)
            return wd_elements
        except Exception as e:
            print('get_wd_elements. Element: "' + element + '". Error: ' + str(e))
            BuiltIn().fail("get_wd_elements")

    def select_drop_down(self, element, option_text):
        try:
            drop_down_list = self.get_wd_elements(element)
            for dd in drop_down_list:
                print("Option text")
                print(dd.text)
                if dd.text == option_text:
                    dd.click()
                    print("Click option successful")
                    sleep(10)
                    break
        except Exception as e:
            print('Select drop down failed. Element: "' + element + '". Error: ' + str(e))
            BuiltIn().fail("Select drop down failed")