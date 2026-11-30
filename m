Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078010;
	b=USHa/Aia2U4hjwkH8ISuCZBwXP83R65jhdhFQ0hZV7bUXQS2agKNq0hs5SsVwaJjATgs
	 VsR3Hz/3LP52PckuQ+B0Xx7ZovEvzG+N118HWMUdPCnVwzH2QpYB/HBy7TOj8Tz3iE24E
	 0ZlUTReIf9y4dlGme9zoS83HIqZEezcBDgaj70kIAwNZ/7Vg47tCtskRayQKQvAiSorCg
	 JdEuq4id9sTu6sWrDIQxJ1NZJ/JXvgv/GQjjZPRXaeDg2WqKbkgIsK93RE0ztTrz8cpQk
	 Gzix9FNPnRkNcCO6uKFBTLc8JuwBSARbbeNhJuYY28jfrHtfsX7GS1sO3EX6z1IV1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078010;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
	b=vbrdc+32hRJD5KQcj+oIqtSL3hxlACo1EDNUqVFzAlYARRPG29A1I24en/dSfzKL6Obt
	 6euy2mo9V1pTcjHmwy3bKT68rYfOn/3jB6NIWuR/IUWM/M+908Bo22UxzaLwHFrCcZLmY
	 hiTUZdYiF7H93ilLVukR1pW3fgtoXok8pVxMLUabvzCCngDWwtFqqMYnqf1e+CKSh0Mo7
	 2WgHTYji7t7ZH8JzW/l+/ntXCrxMldpEFsVR9C/idN+WcLJQ/SkrIqRK29YBNb2Uac4wX
	 /WAhjLxo2k0o2a8Xquts9bCHUxhGzfNZjgaxs0RD2+FCOqBF7i0VVS0Rl2RLMyOdqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WM9wGVmt;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7120D606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7120D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WM9wGVmt
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3194202a12.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078010; x=1796682810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=pQp+msr/okLw/cCMbJJ/BZQueCiJMQJ+lptx65UZ7L6k0IyjxQPo9K6QuEt0yyYlZV
         slwAG8Dxo5leQLJ4+mZd1jt+fujsQhrRgBLRjh/JYJ5k7SfHmvBsm+lbLtgZXR88sOQW
         Ptpod5J4EabPoYpm2uUzu50Lo7oEB+iwfU9hAqc6z8JI4Jr0S2GcZhP6yZSmQJ68vfFn
         3tdHe8sJyyAiB68qbvVnb1HN4DKgk+pxoPwPZQTYZmOVGs/E0n3zxmEqkls3grOEsICm
         l1mMuUfrm+TEfMQZMCcD0mu9H8RRFb6R2t8+d0UO/03CbObALFzfFL5AsTkyScB5hwPy
         DFvg==
X-Forwarded-Encrypted: i=1; AL+hErEukkCW7kgFLlKa0mqWvX0kZ9lT2tbByZgDArLzz5UYcSwENdQCgrNgsmHr4Y7CEYeSoNuhyhy/sWkiSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CsEei8wSAKiD5BxhQY2/L7ri0Z1UFKk7JHJLVpT2/yCNYFHPB
	KFZPTLJYAIMv0YlvLiFEKKbI1PldeI/LyNTQRQVRjfoFe75ltrJhZ7OKgb0YT7gKsVhSHZpgNy+
	5ICIB8gNs5qOqDKyzkd09qv18Apl6QgNeKUEgfOiQNEAgpwGLQ4sE6IIF2rKgtQ3pwQpMWHbxvd
	kgmjkr0GAfi7jB5hufeAxliCgCuDOk83vHF/u8sSB6N5B5LDDHQZPhS9hbOr/xc+VUhPhDXkme9
	hdejE9clFmaLquwmhrKUOs=
X-Gm-Gg: AZFdTZcpWmqQNoV73zzEn+tMqkDC0cOMldhuvDDTPQ6EZxFoI3R06jkbpq5kDhhw4TQ
	lBghXBVMpyqygudwmKUS8UyZPuQE8wBTafjjB9H76qD3AV7ZmnzocK8X+LNSctNoauWEdNcxUOH
	EqvXwIeQv5h1xcn6ywBTrbAGD0yYXwbhG4a55vrjPgN3zDkiG1pEaZfQy8WABt7ZDyZTohvBW0w
	sPK31QAlvZX9MRXa58perC9NqFODlkscP+KrC4rsYTXD3q3K6hpr1HyoiAnPk38QMkB7yQ+62sa
	umQHJkHGACON4UMCH9EO+ypdlG9dnuJwchZ6LAYU2PQnBvtP31EsvQE3wyXz7K+Nt2qsXCRtzrC
	fIG8bGC0ZNYuUMdo1fk3jDcluczO+hvw44nEJB1zrsOH4vKhT35YQRPc/0VFyWWMc7dqGeBqseT
	fm1tXaOs32le5Tm8cnogNqsYJtlcJ8UU4WTXv8FweQPuU=
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr33103702a91.17.1796078009573;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac86baasm22044474a91.1.2026.11.30.14.33.28
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so14192382eec.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 14:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078007; x=1796682807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=WM9wGVmty8OokhRwbY7MjuUZTp4iP/R2vw5OlrTI12v4NT1ZIBr1RXwvwOzy1ln3ah
         J1GJAzMwtP6PRXxHyB1AtoxypNV2vUkd5dz6mWkpXlug7BYxL/UIxMji6U4YAaWKS+T1
         ToCtfhoEk9O2GHZ7OhiX+/9YmReoL/XFpO4nY=
X-Forwarded-Encrypted: i=1; AL+hErHzpqigGS/IyQLy4naPrWPSDKXjNv39QrdnSClblHd+YawxXiOUKUreJe7XVx4ykhP2v5Ak3nm8Og3puw==@vger.kernel.org
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943305eec.5.1796078007330;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943269eec.5.1796078006479;
        Mon, 30 Nov 2026 14:33:26 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:25 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 0/2] hwmon: TI INA236 support
Date: Mon, 30 Nov 2026 14:33:08 -0800
Message-Id: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for the TI INA236 power monitor which is
virtually identical to the existing TI INA232.

Yuval Raviv (2):
  dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
  hwmon: ina2xx: add support for TI INA236 power monitor

 .../devicetree/bindings/hwmon/ti,ina2xx.yaml  |  3 +++
 drivers/hwmon/ina2xx.c                        | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)

-- 
2.34.1

