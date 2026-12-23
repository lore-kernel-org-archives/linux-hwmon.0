Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028483;
	b=Y1qUJHoJA8nN3UGXvolZn617dr00vxyKLTwdc9QuWFFMwij0q+lkQGL3fN6BlZ338aXk
	 iaWUgn4/XE3qk+bcGeL11bSdcpRjVU/NPAMlS6KlPz+QaE/4RkurEhIgX00uicVQke8YN
	 ZS3pe/u3/KaaAUz5OuUahiqt6cfXh2b24vdCCcwTiTSGFH5qR6v38NBrn1tDf236CFn6V
	 89iMOpZU3ntupfBQL3mn9+Oq5S/jNZ0ng1DrHzOPoVLQM1It9QSBE7P/u3p+xxtGJxiiq
	 RSySymzKOyT3WnwhtUZcOrtXYQjcPejefCRvWZS2TwiocwCTjHCCUgx71O1v3y97s3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
	b=vHheet547S6awb7JlE9A6c2KdrqKOgqpqRWhRYTRXwx0ODYdZrK3GlGHP9URnL3FQ9Ho
	 ooygCBsI7LuihZ8cBvoL0/zENGRdE6HP5y5ExEzTQmgQtqGhW4mDEYvnCTPSU4Npk8tUZ
	 AOPvc9lVrI3PjeNp16FKp3S9XlAablTAvoULpDub8vEjA6wRq/Gav8cYlV1FXkFOo+3Fu
	 s//fymsXyrqfmtlGhE1GAZlYrtz4OyS/IuSck4sLakgAkvLSIMd/yQQcLRYtXHwFPFtNk
	 Izk/bDo37iB7wubY0YHNNbkj4JUMY36lrSL5pBScpl8CmnVmydbbtyrR0iHRPdZa5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99869606A33C
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99869606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5690bc00e9so302750766b.3
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028481; x=1798633281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=Qympcsgxhzjfn9hWngVZTSol77eEdrg7G+C6Gj+zLEDQA/74AmvdJ/eTsWBw4gS42R
         Qlc1P0gCw0aNWcnbLItKHf7f2O47FaQQEb0qky5HqzGa2RH8lxxFz1dc+OMQuXPXPyds
         637Jt+g3P0eyNT1tas5sytXU9FzkuPDBOmeQxWCcNQmtTA6Wl+5BE+FCDib3RptHx7vG
         RLnAV1BgCTfel9fbHcewr6bMTv7l0mKZnmrERy95GGgb712HuCMko4Q+8EhUbtMP7QNq
         sORiNCIiNjIEknxApPo/HCt5w1c58tEFLTZyojRi48jlDA2dNI3fP7WaVHu1eJYDQDGb
         2n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028481; x=1798633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=gu3f6TX+s/j//y2igX0gzdVd67/ObmpnRqhxPdmGvim/P1M0NGarzR8m4uzpjUa2Ly
         B1tBgT9abSH1TwmajvPsbx+wFKbW500xPDeFdEPjI6wCXxj8//B2IcT3w11tbEiuX43V
         IdnT3iV2EOw2p+cqFs0fBqhR4+Jwv3lB9DfM6nVruNtY2Tu/xOZeGtgqnkta1gZumQrf
         dsL1vIUyYa9sBv/vjNZ9Eu8MeNHfpAhaMlcmkze8v5aLg9pHG0Xb1Z0+LAx8QgUS8/fd
         C3od/okOXa4UfJudm1zn3N5od+WX1IC+HjAiQymbsIiSnR1G/hKBaqX3mHca8hF6qGmr
         LmkA==
X-Forwarded-Encrypted: i=1; AL+hErHZ3flDx8gfGBoAzQw2R/0KdV1E4ncRsSK6d25SPrmm2/IvkkPJPLBYM+2WaZvwZnJgJAttVrolBowgfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1MRGA9p6juGqSqt1eK4dFCTXFlc3RzMME0Rq5NRPuvXRLmu3L
	a8/Z7tsbvF8j87UuyV4f4JACR5ltFBeZ47Tt58D6/yiHHkmGLkyRat8cnLBMxxE10g==
X-Gm-Gg: AZFdTZdHUh9xEICDuPPHQBVnNeXpGw2nHV30Cts9KbyWYxxh1lAUnDs3dan0A4pU/Je
	gBgjk4AIXA2MEqeUkdDfbMEEhK2PG/GfZUZFUsXAw2/s1j20lWpfpfZmIV23wwQ3twpA4czjBqb
	9yviguzGkGc0uYmZanrqdVPM4/BqtSlJ1bvpnFpVVN0vnKCJUrBL5tetQ9eOmWSmxdOUh23Ukvd
	bggPDNWyJhq13UWpT9894ItE1Jbi7mlOgmJ2e+9yaBv+tkgxDhk39SFFzussbZSJwYvEsgWmGFG
	CpWSdx5SDRYr6t9eQnuIuD6q2G/qyDPDJkNE0tBsVflZl7YSuPFqOZhOx4wdtleAVXI4Izi7B50
	JpdAH3mxK7o5mbV7gIWxe83V4NKIEuC1LZaJqKxG85uAfmPHTGrgd5jEnpaiCId+T3rzrEE1le9
	Lokxl7HExbezxvwJ9i/H/F7B5PJFcakI+CZU3fKhIXCQRBx1GbFKQffKgo8YwoVfqocLF16rgkZ
	ddU06tGxaA31aSFnWZiashbY3yzIIRRT87pkKnvHKJIFaFp88LJCJ9lT7eqfoyOBTQ3my1QrF1E
	oyKc0eXITLU74lf4TcCPt6rQzNOTBbFC8MYXDVbRHE32jPlbfaT4vkdopBJfd6DJ5Fpqt4IZCsh
	SGJxy+bploTDg/qTjl5QihxCkbnNDFnAmFUjkcYvOmJB23F8VUObMUOrVpt27h1NeON/L5NTzzO
	OybK6jFjQU7E8kA4oMcv7T/pqR6J1nlq7LanTIdZKsqCjNmC8dcdoAbUqMnMHGFrchQdHRqYpKp
	w5qmGhU0yQIDGo/CWKjPmfdyDDxGQ5HgTQlrB3NOFHnOUdPpD2f9fdOHhRRcwkVdunpCA8fs5R0
	jUVS+QyZ7EglnNzUFTUiRXHb1USjePdZ6w==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr369532966b.14.1798028480894;
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/7] wifi: ath11k: register the cooling device of every radio without hwmon
Date: Wed, 23 Dec 2026 13:21:11 +0100
Message-ID: <b788164bc31585c072b66ceb17205a37a09c856e.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath11k_thermal_register() returns from the loop over the radios when the
hwmon core is not reachable, for example with a built-in ath11k and hwmon
as a module. Only the first radio then gets its cooling device. The others
cannot be throttled by the thermal framework.

Skip only the hwmon sensor of the radio and go on with the next one.

Fixes: a41d10348b01 ("ath11k: add thermal sensor device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..ad3b53d992eaf 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -192,7 +192,7 @@ int ath11k_thermal_register(struct ath11k_base *ab)
 		}
 
 		if (!IS_REACHABLE(CONFIG_HWMON))
-			return 0;
+			continue;
 
 		hwmon_dev = devm_hwmon_device_register_with_groups(&ar->hw->wiphy->dev,
 								   "ath11k_hwmon", ar,
-- 
2.53.0

