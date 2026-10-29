package com.mod;

import android.app.Activity;		// obvious
import android.content.Intent;		// interaction intents
import android.graphics.PixelFormat;// color and appearance constants
import android.view.Gravity;		// constants for object placement
import android.view.View;			// obvious
import android.view.WindowManager; 	// obvious
import android.util.Log;

import android.os.Bundle;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Button;

import android.app.Fragment;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.File;
import java.io.BufferedReader;
import java.nio.charset.StandardCharsets;
import java.util.stream.Collectors;
import android.net.Uri;

public class modmenu {
	private static WindowManager wm;
	private static Button btn;
	private static Button filebtn;
	private static Button runbtn;
	private static LinearLayout menu;
	private static boolean menuOpen = false;

	static {
		System.loadLibrary("mod");
	}
	
	public static native void testop();
	public static native void loadZip(String addr);
	public static native void runMod();

	public static class ResultFragment extends Fragment{
		@Override
		public void onActivityResult(int requestCode, int resultCode, Intent returnIntent){
			super.onActivityResult(requestCode, resultCode, returnIntent);
			if(resultCode != Activity.RESULT_OK || requestCode != 1 || returnIntent == null) return;
			
			Uri ruri = returnIntent.getData();
			java.io.File temp = null;
	
			try{
				temp = new java.io.File(this.getContext().getCacheDir(), "meowzip.zip");
			try(java.io.InputStream in = this.getContext().getContentResolver().openInputStream(ruri);
				java.io.FileOutputStream out = new java.io.FileOutputStream(temp)){
				byte[] buf = new byte[4096];
				int bread;
				while((bread = in.read(buf)) != -1){
					out.write(buf, 0, bread);
				}
			}			
			loadZip(temp.getAbsolutePath());

			} catch (Exception e) {
				Log.e("uwu nya", "oopsies something explosioned when getting zip file owo");
			}

			Log.i("uwu nya", ">w< got the file nyaaa!!!~~~");
		}
	}
	public static void loadMenu(final Activity activity){
		activity.runOnUiThread(new Runnable(){
			@Override
			public void run(){
				final ResultFragment fragment = new ResultFragment();
				activity.getFragmentManager().beginTransaction().add(fragment, "ResultFragment").commitAllowingStateLoss();
				activity.getFragmentManager().executePendingTransactions();

				wm = activity.getWindowManager();

				btn = new Button(activity);
				btn.setText("Mods");

				menu = new LinearLayout(activity);
				menu.setOrientation(LinearLayout.VERTICAL);
				menu.setBackgroundColor(0xffffffff);
				menu.setPadding(50, 100, 50, 50);
				menu.setGravity(Gravity.CENTER_HORIZONTAL);	
	
				TextView title = new TextView(activity);
				title.setText("Meow");
				menu.addView(title);

				filebtn = new Button(activity);
				filebtn.setText("Load Mod");
				menu.addView(filebtn);

				runbtn = new Button(activity);
				runbtn.setText("Run Mod~");
				menu.addView(runbtn);

				WindowManager.LayoutParams btnparams = new WindowManager.LayoutParams(
					 WindowManager.LayoutParams.WRAP_CONTENT 
					,WindowManager.LayoutParams.WRAP_CONTENT 
					,WindowManager.LayoutParams.TYPE_APPLICATION
					,WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
					,PixelFormat.TRANSLUCENT
				);
				WindowManager.LayoutParams menuparams = new WindowManager.LayoutParams(
					 WindowManager.LayoutParams.MATCH_PARENT
					,WindowManager.LayoutParams.MATCH_PARENT
					,WindowManager.LayoutParams.TYPE_APPLICATION
					,WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
					,PixelFormat.TRANSLUCENT
				);
					
				btnparams.gravity = Gravity.BOTTOM | Gravity.CENTER;
				btnparams.x = 0;
				btnparams.y = 0;
	
				filebtn.setOnClickListener(v -> {
					Intent chooseFile = new Intent(Intent.ACTION_GET_CONTENT);
					chooseFile.setType("*/*");
					chooseFile = Intent.createChooser(chooseFile, ".tl pls~");
					fragment.startActivityForResult(chooseFile, 1);
				});
				runbtn.setOnClickListener(v -> {
					runMod();
				});
				btn.setOnClickListener(v -> {
					testop();
					
					if(!menuOpen){
						wm.addView(menu, menuparams);
	
						wm.removeView(btn);
						wm.addView(btn, btnparams);

						menuOpen = true;
					} else {
						wm.removeView(menu);
						menuOpen = false;
					}
				});

				wm.addView(btn, btnparams);
			};
		});
	}
}
