Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963086;
	b=La58PaWftG+mzzrI514dqHbnyBi7PEu/WZ6/gY1bJtpqOA3uQWVedEnc/bb8Ou/8BJ6T
	 +s/S3WKCpoiBw/dPmnw7C4NYAEi+h/H5zeOf7CsVL36cx//0PYHwnP5tCqnKFKhIWP+nt
	 KJnDfDEiAmkWsOsJHWs6JZiWK6D4ittZhbnTnl4Sr/j7Na6p61DoYqMBKP78p9UpX4r9R
	 9Ln4tHBGDioCNXoUS0WHADbk40+qvxDYXnhbJViVGqsVIAnT3Wl37XAW+oQdpeKf/ta+G
	 huG7YFOnEU2yNeSn1CSkGGYa6j7PKVhzZEG2UnrEU8J3rOfxj/mgo8DM5TGPCPXEMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
	b=XBmkZA7JG0meZgiT2/Egz1szF9w0bRpAOWjwT8eW6BzWHzJ+qtrCBOn3QVIND+kII+50
	 6IbJ1EBw8mIjr+buYVLiGRUNMIJnq7niQEQsjRTVzJk4Pags7i5zzrxdvsElNzyr0N/5A
	 u5H9Xs5i+DahKC6zADbyrgeikFk7Cab4bvLnPhNR/ycYXiZFiWBhJGk9uoo+V0lbF/D58
	 Gz0Ubcf7T8MkaCFqJvn3AhjmcG4WSvZkoeTuj1RaENMBpHyuNn0P/oCPsB8muG0w8Sp2P
	 LjXs1EJDEZoKn12Cge638VuFRLUDYxhfL6GjEXkPR1vAyAAM/+jcgVUNJv1uXc9YLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vb7Wn+sw;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D71E606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 04:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D71E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vb7Wn+sw
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so141311c88.0
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 20:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796963085; x=1797567885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
        b=vb7Wn+swcMWNkwPWJNgSWmPNjoOYJnkqEQc+fS2HrFEGwXnu4yE/lHKZLQ3gAotW5T
         xM43Zt6lrn6x61LNR75iaGGgQq0jBZnj4eypp/yk7zgUBRQnzyMFo375hsWjYmBrNK75
         ASrQsUuEiatAw5TzSnqdpZ8DfUWGYiiQ+xQffJrBvXq0rgp6s1PE/zWQ4SvCeksG9IMf
         X86puWiOAyAFwbcHo4x2R0M7gGFf1PvIDVCsz/eMZcFApZfd1JkGb1wRCuepfXuwVKv9
         DZdex2hf26gatKawdlFNGC+bhcw+giSuYKKgTmL21Vapjb0FWsH5wo3meJtnquYKNMeo
         H9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963085; x=1797567885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
        b=fSQuN3DgGRHlx9jWmWlFlVZq4ILAAmgF7Gi7GW0SQ+nFYLrGOqvOZngeOLigPx4DnY
         rb/hk3fGgMOtroFHIimvDIQzyEq2dc+dZOSYQjIndEsvxBGuwAsr4TcNTmSnn0DXwffz
         qkv8B2QAu1ldpX41BW7lAalriNk0pCd1pQiVXmKVtEc8bkqS2lhShVij1avy1blxf25d
         HPRRzTXcY5Ul+SccKGSjwGI5eteBfMpICPmR72OxLH6kvaZlmAUSzyb/kmTFcxCeWgxM
         ap7GUv+xIeYadb3iqgS5KMikdgIs06sjr8MMIa7Lm56LAwT7JVMd/oB493s7QMKEX9tg
         PVrA==
X-Gm-Message-State: APuU4Z9stmNt7qeOJKveVVQ7ppbWGHW79Ctc+Q9+9p7V+/OopG7ZAgBD
	ofH25IMsf8IFIxMOFEbNyMfuSXVsCiGirl+8cQQ4vLyiLwAJpfmdnK/WGRocJg==
X-Gm-Gg: AZFdTZfEKxOc2BN914mIVorFpyvXD/eXzHLY91OQPf0IFXS/gGQWPERjTrQcMWPqVVG
	595Pzx6k6ZbWyUyG5KgjU/jiAfc04Wab8Kan4xPyuZRMJW9OoYTpWHniIihbim8Lo8I3vMRYTkG
	gK3TGuYKG5LGfMFGBxVP+4rD2XyaPHP/SDYqkjNyixvhf8JXrRuzVdreacAEUjJ339zBqrVAxwL
	/tV7mQMmm1HFtb+rrxidzs1/ekfdKb8uhsaaKPI/wRs9TzjSi4NYjdw5t60W8UKkpP3TVvy5NCR
	VFy34eekgrXWBpCXSt6QZTwS4eiGR3BrNRyfTizyn1cXdi+5mbDYcCj4PRAJJC2uQlbPrQyezUn
	1Wh7e14VevBGsXdP11HyA5Gp7fIED1Lo5SHmzPVTc1bjs9Kk5M7E7KSqfj8GIbcOTDUbyMEDaOu
	qzUtdrqGQfCzw4a68YX8XHzxZKAOkwAeA0RYmEFyephmSVHYgxbnN2PATvUm5wNCfh2vsb1STdx
	PZ69vkKXUH7Jnh2hLOG9Crn79u9qqbLdMEwy7K81+3taAkqxpAyguxWlMtHb66U0czXvekj68Kr
	W5swFk7q/jLKg++gyR8NxGDS8tNm51ohqZAoKWqnjC3vK8jwOcbWgCU7I/EBAzcZKEARoKh1zWz
	5+ENOhd2eASgwfOaHXaXgH/VhEI00migvP15F6IEyeXU4MF+4zp1jv7ZHay0GSLkVirBFhcomkr
	pZLXpQuRppuGgVPqqgPlNrWin0Eh8SEqlMZ3q8QdoB1THXs/cgjlbgSReeFpg=
X-Received: by 2002:a05:701a:cc06:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b618d8ae03mr380633c88.1.1796963085098;
        Thu, 10 Dec 2026 20:24:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm1370765c88.14.2026.12.10.20.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:24:44 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Jean Delvare <jdelvare@suse.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes
Date: Thu, 10 Dec 2026 20:24:31 -0800
Message-ID: <20261211042431.787217-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211042431.787217-1-rosenp@gmail.com>
References: <20261211042431.787217-1-rosenp@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The automatic fan control attributes of pwm4 to pwm6 have two bugs:

- The auto_point1_temp_hyst and auto_point{1,2,3}_temp attributes all
  pass channel index 2, so they read and write the trip points of pwm3
  instead of their own. Writing pwm4_auto_point2_temp changes the fan
  curve of pwm3, and the pwm4 to pwm6 curves can't be read or changed.

- pwm4 to pwm6 have no auto_point4_temp attribute, but
  it87_auto_pwm_is_visible() maps their attributes as if they had one.
  pwmN_auto_start ends up on the auto_point4_temp slot, which is hidden
  on chips with the newer automatic fan control, so pwm4_auto_start to
  pwm6_auto_start never show up there.

Use the right channel index, and skip the missing auto_point4_temp
slot when mapping the pwm4 to pwm6 attributes.

Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/hwmon/it87.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index a692b612d673..d0bfc8e3fa08 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2203,13 +2203,13 @@ static SENSOR_DEVICE_ATTR(pwm4_freq, S_IRUGO, show_pwm_freq, NULL, 3);
 static SENSOR_DEVICE_ATTR(pwm4_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 3, 1);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 3, 0);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 3, 2);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 3, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 3, 0);
 static SENSOR_DEVICE_ATTR(pwm4_auto_slope, S_IRUGO | S_IWUSR,
@@ -2222,13 +2222,13 @@ static SENSOR_DEVICE_ATTR(pwm5_freq, S_IRUGO, show_pwm_freq, NULL, 4);
 static SENSOR_DEVICE_ATTR(pwm5_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 4);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 4, 1);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 4, 0);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 4, 2);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 4, 3);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 4, 0);
 static SENSOR_DEVICE_ATTR(pwm5_auto_slope, S_IRUGO | S_IWUSR,
@@ -2241,13 +2241,13 @@ static SENSOR_DEVICE_ATTR(pwm6_freq, S_IRUGO, show_pwm_freq, NULL, 5);
 static SENSOR_DEVICE_ATTR(pwm6_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 5);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 5, 1);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 5, 0);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 5, 2);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 5, 3);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 5, 0);
 static SENSOR_DEVICE_ATTR(pwm6_auto_slope, S_IRUGO | S_IWUSR,
@@ -2779,6 +2779,9 @@ static umode_t it87_auto_pwm_is_visible(struct kobject *kobj,
 	if (index >= 33) {	/* pwm 4..6 */
 		i = (index - 33) / 6 + 3;
 		a = (index - 33) % 6 + 4;
+		/* No auto_point4_temp, so auto_start and auto_slope move up */
+		if (a >= 8)
+			a++;
 	}
 
 	if (!(data->has_pwm & BIT(i)))
-- 
2.56.1

