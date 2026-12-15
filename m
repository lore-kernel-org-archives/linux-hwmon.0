Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318044;
	b=dCYgjnmu87uxQGoDfl1mHOWSATnrukk27Ixx1yZ8HlV6koMTB4TzopjHrVi8g4SMS+X4
	 jysbx4VDc/NQSeZ8mBvDUpZrelqjQaf+rgQcOT/sQ7JTnOAPWhWS/z0/Iv8LubvudydQA
	 otsMOK9RYeJBJGDhg2h3z18E6FocsMAEdFWYJtEAArgwa2MknXqgIcq6UEKwDYSx9+L8V
	 LzHc/siA/SqU2fLri+7hUKFOE0zTjL7DLaaIDK+Cmv2arWER7GHBLRmjLs+cyoEiVqUdq
	 9yxZprEP9gWLlPS2j5fikO0u5BgwIBAFnLa5WlBQO3wlxGAgIdJh3y5emVyPO7gxXBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PCdazfLCc5hcTYSUP+V3ohjkk/3W/KbVyJ/z6nF1Ba0=;
	b=rYbXsDsAbFlqJaPivmprliaMId2991jfm7Vi3atgX5tdG6w/UbEFkvv9pk/M+R/Vnfnz
	 sDfupqIkBmNrE34Hc3XfWJqQhEOr0Z7ZUAQFhE+1p3CkYSkikAfvBVrsezC887lKkHEBe
	 fq0WU4Vp0Y6T2HDeNuTc72YQu1pMe7Rbxf4wIYt4H2qBkdUYO7jIS5heH93LuEzUngK7S
	 We/I4Yo4N0+HNRYyE5UUbzz2wq3PUQH9hxV3Fp8nJz6TlbLP60F0tzoOqd+N0w7lmSbbo
	 QgRJet8Jvg8QAqHSqyzX1XIx85FQwXktMK01UVaEhjxA3eboisk44qe+k5XV7lWPs+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b="C7/BfSCt";
	arc=none smtp.remote-ip=148.163.152.46
Received: from mx0b-00823401.pphosted.com (mx0b-00823401.pphosted.com [148.163.152.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB6B606A695
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 07:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB6B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=C7/BfSCt
Received: from pps.filterd (m0355091.ppops.net [127.0.0.1])
	by mx0b-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Fx9p182666;
	Tue, 15 Dec 2026 07:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=DKIM202306; bh=PCdazfLCc5
	hcTYSUP+V3ohjkk/3W/KbVyJ/z6nF1Ba0=; b=C7/BfSCtL/KnAJtIHGZK39a4tT
	F0VHsJM/1chn2oSUoZV7zEO5CLt1DB2JQ8zDkyQV3DXJ7S5gLwXz+CLhI9gIb3Wu
	ye3x4rBl0G6Lm23kETCKvBcxmq9nOdatdxps+d6ZxGMnFmB6Q6ul/BbO78SYfPKf
	8w7OGlvb8FDUOADHnY4eZSSLGr95aBxhO5CxxEAK8iFQoqTIqwG4dALziCD5vfEP
	EqJMFhde7J2PFuRCwyeY/wNZtDnG2vi1fh6DP4hkvgZBcRCc8liSX6OBoG/8dhik
	mvh2KYMkeNNTHEx9I26ZMu9xR/il0LM/aTjveoIJnp3KUF7FwXP3yGn1GPlA==
Received: from hkglppfpool1.lenovo.com ([103.30.235.218])
	by mx0b-00823401.pphosted.com (PPS) with ESMTPS id 4jhkce3n7m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:00:22 +0000 (GMT)
Received: from shelppfpol1.lenovo.com (unknown [10.122.146.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool1.lenovo.com (Postfix) with ESMTPS id 4jpSYf6b0cz9vWk0;
	Tue, 15 Dec 2026 06:58:14 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by shelppfpol1.lenovo.com (Postfix) with ESMTPS id 4jpSc42rzjzYlk7M;
	Tue, 15 Dec 2026 07:00:20 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v1 2/2] hwmon: (lenovo-shm-sensors) Document the NCT6692D
Date: Tue, 15 Dec 2026 15:00:18 +0800
Message-ID: <20261215070019.32490-3-lijq9@lenovo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215070019.32490-1-lijq9@lenovo.com>
References: <20261215070019.32490-1-lijq9@lenovo.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX6UsrvFITzvAy
 iUlecAKugWSie7EbwNrnRnLi2W6Uw+ngdB+m8MwLObb6mdm9mOmQ2+aRBtQlhiltb79Wnkuao5W
 e2L4dT0y+PZw0NmLis/VRlFY7SqJOck=
X-Proofpoint-GUID: dNyReaJArneoinmd8MrsQ-Q5wUiJ3c61
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX6sJ84D7q/kRo
 9Ct9d/CmsIGRftiq0gp/Fv+mYczggxJ+6XkC0WCYpDVWJw/qq9NjTZyBr6yM9mHdlkQwWtFJoD0
 rw0Q/1Epgjok1cuD1LIh9OIrgYRU2irQDvUhDkC15LqJo+OGiOeTGelln0JAwqf7qt/k+10ZFSN
 3HYBp/umk+zfFpMha+LlgPslN/lP3spP5S4iln387vmi+UG/34aYTL0t8xSix9T2pbofNJEFfEd
 Hd/YQWfUvdoHP6qtaT6IO9YixG84WDuvtXGIkTFYqfmNvP3R/05cLbZ2USAx/HLnBoi/wgYojZp
 lDILweJ6mE7ov5GMgD18nN9C/XwcDMsXfgzaKrLHjXhhQycsmL3WTd4adjQfazace9X6kpp1OoI
 SFasZsMSxsedpAsnRvHpUBneYXb2JdgLF8rHuI53emOttWD0u1H4DYf9AibW4rWeNwnwlbJb1RR
 1G5fWpvgw4TObcDWWcQ==
X-Proofpoint-ORIG-GUID: dNyReaJArneoinmd8MrsQ-Q5wUiJ3c61
X-Authority-Analysis: v=2.4 cv=esdKXYpX c=1 sm=1 tr=0 ts=6b20e586 cx=c_pps
 a=yIlUyoB/d3ZP/uZUHEUQoQ==:117 a=yIlUyoB/d3ZP/uZUHEUQoQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=faLMhqsB0ZTpFNi-tw5Q:22 a=8k6WQxmsAAAA:8 a=B2lk3Nyk_7w2NTLUsc4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027

List the ThinkStation P3 Tower (board 1064) among the supported systems
and note which channels its firmware describes: the CPU, PCH and system
temperatures, while the remaining temperatures and the fan headers are
exposed by number only.

The new entry follows the product name of the 13th generation board; the
existing 106f line is left as it is.

Signed-off-by: Jiqi Li <lijq9@lenovo.com>
---
 Documentation/hwmon/lenovo-shm-sensors.rst | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/lenovo-shm-sensors.rst b/Documentation/hwmon/lenovo-shm-sensors.rst
index d4534398ddaa..917d30a6e027 100644
--- a/Documentation/hwmon/lenovo-shm-sensors.rst
+++ b/Documentation/hwmon/lenovo-shm-sensors.rst
@@ -6,6 +6,7 @@ Kernel driver lenovo-shm-sensors
 Supported systems:
 
   * Lenovo ThinkStation P3 TWR (DMI board name ``106F``)
+  * Lenovo ThinkStation P3 Tower (DMI board name ``1064``)
 
 Author: Jiqi Li <lijq9@lenovo.com>
 
@@ -27,7 +28,9 @@ than by the controller, and therefore differs between machines. The
 driver selects a layout by DMI and then checks that the candidate window
 holds plausible sensor data before exposing it, so a machine whose
 firmware lays the window out differently reports no sensors rather than
-incorrect ones.
+incorrect ones. On the 1064 board the offsets are the same; its firmware
+describes the CPU, PCH and system temperatures, so those channels carry
+labels there, while the remaining ones and the fan headers do not.
 
 Sysfs interface
 ---------------
-- 
2.43.0

