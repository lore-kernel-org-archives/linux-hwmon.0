Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688084;
	b=L8jD1SpLf3pus+WIdyZsiCGxMoXFabV7WwUhkm/6k28cj/yOmKH4FClyIc2VlthmOOb3
	 OtNMk8gOIGeo+9Ofbum/OK01yif7UWTGq0zO+mLJ3ARko5LYsqVURxHtjTQs9eq4cWTzo
	 /te1NaLmxJO3QS2OYLKO89E4JbQZCldHe8/iMNCDk/WVPETxuiAzRG9iu2wD6Di86fkMk
	 2OwWRNeyrXF8aFGndQFhiq8T0Tlg8FmxnvR7ykCc9Rb4xH39/XAkcO6A1vHzs6tK8iWOW
	 HLpxKhMsdtbXkhO+RZmK5CFYAovcGjPxORn5usCLAA5bHXgzoiKMX0OG+y4Y7YBbypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688084;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=EyLKB2QPwEm27xrnL20+yrmVJ8kCoAn37t/aS/1gl2k=;
	b=2a2wCnTAwrBp3fTQSMxKTIyAkEBrwS4sqXcxmBdiesSRWm/26/I0hRslB4NbGqx0yBAv
	 2XvNxWSEYvDviapN0/j9p9wyWny+mUB8zEA5fknHN351gvTjOQDHhDutC9+85bo6Hse09
	 mfdrdGFWJz1RH3U9qLBDh+73QZ38rVU1VO65XkU7T+bG9copwepczwpmLNoeNuwDwcMJ1
	 nRvAixq+jQYCtSD5z07J83JFe2WAMMcsZA75sE6u/WPmnsnFIe+1JpkGsqRdTmZ9Y3mJm
	 GoDxVGUqy8Cq5Iav4jDO5LGAlF5/h44vkzUx58wqdkd/FlObeS/Loha7kHd6TayiiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=CLtliMS1;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023A3606A32D;
	Tue,  8 Dec 2026 00:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=CLtliMS1
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jjzdq30w4zKmxW;
	Tue, 08 Dec 2026 01:01:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1796688079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=EyLKB2QPwEm27xrnL20+yrmVJ8kCoAn37t/aS/1gl2k=;
	b=CLtliMS1KSgwj+SoM9j7Nhm064WzQ1fnHJrBdvj5exRLb1+Adae2ykW19ieXp8JTVieUNX
	X6/ZbM5JnDsRMVeM/5XtLamhYENFTfed5o3hL8F+nfwoaIGD5A1hpT3Rq1YogrofgLCWAl
	G5ay/GM2gl88Q36vN+pCZnIaNQ3kxowJFtY/Y5+pm3QukDYbsSWmAfLXlB++dXaylaVZV7
	wYO21IB0rSbL9mAVbA6/qItaexRqRdk7NWpFcAhdamAOiGLUsBj0JTXvjB+11/2G68RbpP
	QeUKfpEcyNYBVOWQTCEwPBMeMYXGp/q7YNllBOBnHZ47H5RomGCONg6ojaLKQA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (nct6683) Keep the manual duty cycle if manual mode is set again
Date: Tue,  8 Dec 2026 01:01:14 +0100
Message-ID: <20261208000115.37425-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jjzdq30w4zKmxW

Writing 1 to pwmN_enable of a fan which is already in manual mode does
not write to the EC, but it replaces the duty cycle to be restored on
resume with the current fan output, which is what pwmN reads. The
output may not have reached the duty cycle set in manual mode yet, for
example right after pwmN was written or right after resume. If
pwmN_enable is set to 1 at such a time and the BIOS switches the fan
back to automatic mode on the next resume, the driver restores the
output read when pwmN_enable was written instead of the duty cycle set
through pwmN. pwmN_enable reads 1, and pwmN reads that output until
pwmN is written again.

If the fan is already in manual mode and the driver has a duty cycle to
restore for it, keep that duty cycle. Switching from automatic to manual
mode still sets the current fan output as the duty cycle.

On an MSI MAG B850M MORTAR WIFI (MS-7E61), whose BIOS switches pwm16
back to automatic mode on resume, pwm16_enable read 1 after resume from
S3. Without this patch, pwm16 read the following 20 and 30 seconds
after resume:

- 153 after setting pwm16 to 153, as expected;
- 153 after setting pwm16 to 153, then to 102 and pwm16_enable to 1
  right after that, although pwm16 read 102 before suspend;
- 102 after setting pwm16 to 102, then to 153 and pwm16_enable to 1
  right after that, although pwm16 read 153 before suspend;
- 133 after setting pwm16 to 153 before a previous suspend and
  pwm16_enable to 1 right after that resume, when pwm16 read 133;
  pwm16 read 153 before the next suspend.

With this patch, pwm16 read 153, 102, 153 and 153 in these cases, as set
through pwm16. In the last case, pwm16 read 146 when pwm16_enable was
written.

Fixes: cef9eddf41e7 ("hwmon: (nct6683) Restore manual fan control after resume")
Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>
---
The commit this fixes is only in hwmon-next so far, in case you prefer
to fold this in.

I used an AI assistant (Claude Code) during development. I reviewed all
of the changes, tested them on the hardware described above, and take
responsibility for them.

 drivers/hwmon/nct6683.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index e93e36533b83..000d917da26f 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -1215,10 +1215,16 @@ store_pwm_enable(struct device *dev, struct device_attribute *attr,
 	manual = val == 1;
 
 	mutex_lock(&data->update_lock);
-	/* Keep the current duty cycle when switching to manual mode */
+	/*
+	 * Keep the current duty cycle when switching to manual mode. If the
+	 * fan is already in manual mode with a duty cycle to restore, keep
+	 * that one: the fan output may not have reached it yet.
+	 */
 	cmd = manual ? nct6683_read(data, nct6683_pwm_reg(index)) : -1;
 	if (nct6683_pwm_manual(data, index) != manual)
 		err = nct6683_fan_ctrl_update(data, index, manual, cmd);
+	else if (manual && (data->pwm_manual & BIT(index)))
+		cmd = data->pwm_cmd[index];
 	if (!err) {
 		if (manual) {
 			data->pwm_manual |= BIT(index);

base-commit: 8e524959bd8a8a7b47622d216cd98068c570ed49
-- 
2.56.1

