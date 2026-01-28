import * as THREE from 'three';

const ThreeFocus = {
    mounted() {
        this.initThree();
    },

    updated() {
        // Handle updates if needed
    },

    destroyed() {
        if (this.reqId) {
            cancelAnimationFrame(this.reqId);
        }
    },

    initThree() {
        const container = this.el;
        // Ensure container has dimensions
        const width = container.clientWidth || 300;
        const height = container.clientHeight || 300;

        // Scene
        const scene = new THREE.Scene();
        // Transparent background
        scene.background = null;

        // Camera
        const camera = new THREE.PerspectiveCamera(50, width / height, 0.1, 100);
        camera.position.z = 5;

        // Renderer
        const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
        renderer.setSize(width, height);
        renderer.setPixelRatio(window.devicePixelRatio);
        container.appendChild(renderer.domElement);

        // Lighting
        const ambientLight = new THREE.AmbientLight(0xffffff, 1);
        scene.add(ambientLight);

        const pointLight = new THREE.PointLight(0xffffff, 2);
        pointLight.position.set(5, 5, 5);
        scene.add(pointLight);

        // Object - A "Focus" Crystal (Icosahedron)
        const geometry = new THREE.IcosahedronGeometry(1.5, 0);
        const material = new THREE.MeshStandardMaterial({
            color: 0x6366f1, // Blue/Indigo
            roughness: 0.2,
            metalness: 0.8,
            wireframe: true
        });

        const innerGeometry = new THREE.IcosahedronGeometry(1.0, 0);
        const innerMaterial = new THREE.MeshStandardMaterial({
            color: 0x2dd4bf, // Teal
            roughness: 0.1,
            metalness: 0.1,
            transparent: true,
            opacity: 0.8
        });

        const mesh = new THREE.Mesh(geometry, material);
        const innerMesh = new THREE.Mesh(innerGeometry, innerMaterial);

        // Group them
        const group = new THREE.Group();
        group.add(mesh);
        group.add(innerMesh);
        scene.add(group);

        const animate = () => {
            this.reqId = requestAnimationFrame(animate);

            // Rotate
            group.rotation.x += 0.005;
            group.rotation.y += 0.01;

            // Pulse scale
            const time = Date.now() * 0.002;
            const scale = 1 + Math.sin(time) * 0.05;
            group.scale.set(scale, scale, scale);

            renderer.render(scene, camera);
        };

        animate();

        // Resize handler within the container's context
        this.observer = new ResizeObserver(entries => {
            for (let entry of entries) {
                const { width, height } = entry.contentRect;
                camera.aspect = width / height;
                camera.updateProjectionMatrix();
                renderer.setSize(width, height);
            }
        });
        this.observer.observe(container);
    }
};

export default ThreeFocus;
